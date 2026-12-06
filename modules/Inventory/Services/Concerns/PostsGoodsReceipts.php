<?php

declare(strict_types=1);

namespace Modules\Inventory\Services\Concerns;

use CodeIgniter\Database\Exceptions\DatabaseException;
use Modules\Core\Exceptions\DomainException;
use Modules\Core\Services\OrganizationPolicyService;
use RuntimeException;
use Throwable;

/**
 * Pengganti InventoryService::postGoodsReceipt().
 *
 * CARA PAKAI:
 *   1. HAPUS method postGoodsReceipt() lama dari InventoryService.
 *      (Method milik class selalu menang atas method trait, jadi kalau
 *       tidak dihapus patch ini TIDAK akan dipakai.)
 *   2. Tambahkan `use \Modules\Inventory\Services\Concerns\PostsGoodsReceipts;`
 *      di dalam class InventoryService.
 *
 * Trait ini memakai dari class: $db, $productBatchModel, $stockMovementModel,
 * $goodsReceiptModel, $purchaseOrderModel, dan currentTenant().
 *
 * Perubahan utama dibanding versi lama:
 *  - READ COMMITTED: query agregat tidak lagi membaca snapshot lama (race over-receipt).
 *  - Status PO dicek ulang saat posting.
 *  - bcmath (string desimal) untuk semua qty & harga; sisa pembulatan masuk batch terakhir
 *    sehingga total batch dalam satuan dasar == quantity_base item.
 *  - Kebijakan expiry, penerimaan bertahap, over-receipt, dan nomor batch mengikuti settings organisasi.
 *  - key batch_breakdown yang bukan item GR ini ditolak.
 *  - DomainException (404/409/422) menggantikan RuntimeException polos.
 *  - Hasil commit dicek.
 *
 * ASUMSI: quantity_base pada goods_receipt_items & purchase_order_items berskala 3 desimal.
 */
trait PostsGoodsReceipts
{
    public function postGoodsReceipt(
        int $receiptId,
        array $batchBreakdown,
        int $userId
    ): array {
        $tenant = $this->currentTenant();

        // Kebijakan dibaca dari settings organisasi, bukan dari input frontend.
        $policies = (new OrganizationPolicyService())->resolve((int) $tenant['organization_id']);

        // Validasi struktur payload dulu (tanpa DB, tanpa lock).
        $breakdown = $this->grNormalizeBreakdown(
            $batchBreakdown,
            $policies['inventory']['require_expiry_date']
        );

        return $this->grTransactional(function () use ($receiptId, $breakdown, $userId, $tenant, $policies): array {
            // Resolve PO induk tanpa me-lock GR lebih dulu.
            // Relasi GR -> PO tidak berubah setelah draft dibuat.
            $reference = $this->db->table('goods_receipts')
                ->select('id, purchase_order_id')
                ->where('id', $receiptId)
                ->where('organization_id', $tenant['organization_id'])
                ->where('organization_unit_id', $tenant['organization_unit_id'])
                ->where('deleted_at', null)
                ->get()
                ->getRowArray();

            if (!$reference) {
                throw DomainException::notFound('Goods Receipt tidak ditemukan.');
            }

            $purchaseOrderId = (int) $reference['purchase_order_id'];

            // Urutan lock global: purchase_orders -> purchase_order_items
            // -> goods_receipts -> goods_receipt_items.
            $purchaseOrder = $this->db->query(
                'SELECT * FROM purchase_orders
                 WHERE id = ? AND organization_id = ? AND organization_unit_id = ? AND deleted_at IS NULL
                 FOR UPDATE',
                [$purchaseOrderId, $tenant['organization_id'], $tenant['organization_unit_id']]
            )->getRowArray();

            if (!$purchaseOrder) {
                throw DomainException::notFound('Purchase Order tidak ditemukan.');
            }

            // Status PO dicek ulang: PO bisa saja dibatalkan setelah GR draft dibuat.
            if (!in_array($purchaseOrder['status'] ?? null, ['approved', 'ordered', 'partial'], true)) {
                throw DomainException::conflict(
                    'Status Purchase Order tidak memungkinkan posting penerimaan barang.'
                );
            }

            $lockedPoItems = $this->db->query(
                'SELECT id FROM purchase_order_items
                 WHERE purchase_order_id = ?
                 ORDER BY id ASC
                 FOR UPDATE',
                [$purchaseOrderId]
            )->getResultArray();

            if ($lockedPoItems === []) {
                throw DomainException::conflict('Purchase Order belum memiliki item.');
            }

            $receipt = $this->db->query(
                'SELECT * FROM goods_receipts
                 WHERE id = ? AND organization_id = ? AND organization_unit_id = ? AND deleted_at IS NULL
                 FOR UPDATE',
                [$receiptId, $tenant['organization_id'], $tenant['organization_unit_id']]
            )->getRowArray();

            if (!$receipt || (int) $receipt['purchase_order_id'] !== $purchaseOrderId) {
                throw DomainException::conflict('Goods Receipt tidak ditemukan atau relasi PO berubah.');
            }

            if ($receipt['status'] !== 'draft') {
                throw DomainException::conflict('Goods Receipt harus berstatus draft.');
            }

            $items = $this->db->query(
                'SELECT * FROM goods_receipt_items
                 WHERE goods_receipt_id = ?
                 ORDER BY id ASC
                 FOR UPDATE',
                [$receiptId]
            )->getResultArray();

            if ($items === []) {
                throw DomainException::conflict('Goods Receipt belum memiliki item.');
            }

            // Serialisasi validasi batch lintas PO untuk produk yang sama.
            // ID diurutkan agar transaksi multi-produk mengambil lock konsisten.
            $productIds = array_values(array_unique(array_map(
                static fn (array $item): int => (int) $item['product_id'],
                $items
            )));
            sort($productIds, SORT_NUMERIC);
            $productPlaceholders = implode(',', array_fill(0, count($productIds), '?'));
            $this->db->query(
                "SELECT id FROM products WHERE id IN ({$productPlaceholders}) ORDER BY id ASC FOR UPDATE",
                $productIds
            )->getResultArray();

            // Key batch_breakdown harus item GR ini; key asing ditolak (bukan diabaikan diam-diam).
            $itemIds = array_map(static fn (array $i): int => (int) $i['id'], $items);
            $unknown = array_diff(array_keys($breakdown), $itemIds);

            if ($unknown !== []) {
                throw DomainException::validation(
                    'Rincian batch memuat item Goods Receipt yang tidak dikenal: ' . implode(', ', $unknown) . '.'
                );
            }

            // Penerimaan receipt ini per item PO, satuan dasar.
            $currentReceived = [];

            foreach ($items as $item) {
                $poItemId = (int) ($item['purchase_order_item_id'] ?? 0);

                if ($poItemId <= 0) {
                    throw DomainException::conflict(
                        'Receipt item harus terhubung dengan item Purchase Order.'
                    );
                }

                $base = $this->grBaseQuantity($item, (int) $item['id']);
                $currentReceived[$poItemId] = bcadd(
                    $currentReceived[$poItemId] ?? '0',
                    $base,
                    3
                );
            }

            // Qty PO dan penerimaan posted (GR lain), satuan dasar.
            $poItems = $this->db->query(
                <<<'SQL'
                SELECT
                    poi.id,
                    poi.quantity_base,
                    COALESCE(
                        SUM(
                            CASE
                                WHEN gr.status = 'posted' AND gr.id <> ?
                                THEN gri.quantity_base
                                ELSE 0
                            END
                        ),
                        0
                    ) AS posted_quantity_base
                FROM purchase_order_items poi
                INNER JOIN purchase_orders po
                    ON po.id = poi.purchase_order_id
                   AND po.organization_id = ?
                   AND po.organization_unit_id = ?
                LEFT JOIN goods_receipt_items gri
                    ON gri.purchase_order_item_id = poi.id
                LEFT JOIN goods_receipts gr
                    ON gr.id = gri.goods_receipt_id
                   AND gr.organization_id = ?
                   AND gr.organization_unit_id = ?
                   AND gr.deleted_at IS NULL
                WHERE poi.purchase_order_id = ?
                GROUP BY poi.id, poi.quantity_base
                SQL,
                [
                    $receiptId,
                    $tenant['organization_id'],
                    $tenant['organization_unit_id'],
                    $tenant['organization_id'],
                    $tenant['organization_unit_id'],
                    $purchaseOrderId,
                ]
            )->getResultArray();

            if ($poItems === []) {
                throw DomainException::conflict('Purchase Order belum memiliki item.');
            }

            $validPoItemIds = array_map(static fn (array $r): int => (int) $r['id'], $poItems);

            foreach (array_keys($currentReceived) as $poItemId) {
                if (!in_array($poItemId, $validPoItemIds, true)) {
                    throw DomainException::notFound("Purchase Order item {$poItemId} tidak ditemukan.");
                }
            }

            // Cek over-receipt + hitung status PO (exact, bcmath).
            $allReceived = true;

            foreach ($poItems as $poItem) {
                $poItemId = (int) $poItem['id'];

                $ordered = bcadd((string) $poItem['quantity_base'], '0', 3);
                $posted = bcadd((string) $poItem['posted_quantity_base'], '0', 3);
                $total = bcadd($posted, $currentReceived[$poItemId] ?? '0', 3);

                if (
                    bccomp($total, $ordered, 3) > 0
                    && ! $policies['procurement']['allow_over_receipt']
                ) {
                    throw DomainException::conflict(
                        "Jumlah penerimaan pada PO item {$poItemId} melebihi jumlah pesanan."
                    );
                }

                if (bccomp($total, $ordered, 3) < 0) {
                    $allReceived = false;

                    if (! $policies['procurement']['allow_partial_receipts']) {
                        throw DomainException::conflict(
                            "Penerimaan bertahap tidak diizinkan oleh kebijakan organisasi (PO item {$poItemId})."
                        );
                    }
                }
            }

            // Batch & stock movement, satuan dasar.
            $receivedDate = substr((string) $receipt['received_date'], 0, 10);
            $createdBatches = [];
            $seenBatches = [];

            foreach ($items as $item) {
                $itemId = (int) $item['id'];
                $productId = (int) $item['product_id'];

                $rows = $breakdown[$itemId] ?? null;
                if ($rows === null) {
                    throw DomainException::validation("Rincian batch untuk receipt item {$itemId} belum tersedia.");
                }

                $receivedQty = $this->grPositiveDecimal($item['quantity_received'] ?? null, 4, "Jumlah penerimaan receipt item {$itemId}");
                $conversion = $this->grPositiveDecimal($item['conversion_factor'] ?? null, 8, "Faktor konversi receipt item {$itemId}");
                $unitCost = $this->grNonNegativeDecimal($item['unit_cost'] ?? null, 6, "Harga satuan receipt item {$itemId}");
                $itemBase = $this->grBaseQuantity($item, $itemId);

                // Total batch (satuan GR) harus sama persis dengan jumlah diterima.
                $allocated = '0';
                foreach ($rows as $row) {
                    $allocated = bcadd($allocated, $row['quantity'], 4);
                }

                if (bccomp($allocated, $receivedQty, 4) !== 0) {
                    throw DomainException::validation(
                        "Total batch tidak sama dengan jumlah penerimaan pada item {$itemId} "
                        . "(batch {$allocated}, diterima {$receivedQty})."
                    );
                }

                // Harga pokok per satuan dasar.
                $baseUnitCost = $this->grBcRound(bcdiv($unitCost, $conversion, 12), 6);

                $allocatedBase = '0';
                $lastIndex = count($rows) - 1;

                foreach ($rows as $i => $row) {
                    $batchNumber = $row['batch_number'];
                    $dedupeKey = $productId . '|' . $batchNumber;

                    if (isset($seenBatches[$dedupeKey])) {
                        throw DomainException::conflict(
                            "Nomor batch {$batchNumber} muncul lebih dari sekali untuk produk yang sama."
                        );
                    }
                    $seenBatches[$dedupeKey] = true;

                    if ($row['expired_at'] !== null && $row['expired_at'] <= $receivedDate) {
                        throw DomainException::validation(
                            "Tanggal kedaluwarsa batch {$batchNumber} harus setelah tanggal penerimaan."
                        );
                    }

                    $existing = $this->productBatchModel
                        ->where('organization_id', $tenant['organization_id'])
                        ->where('organization_unit_id', $tenant['organization_unit_id'])
                        ->where('product_id', $productId)
                        ->where('batch_number', $batchNumber)
                        ->first();

                    if (
                        $existing
                        && ! $policies['inventory']['allow_repeated_batch_number']
                    ) {
                        throw DomainException::conflict(
                            "Nomor batch {$batchNumber} untuk produk ID {$productId} sudah ada."
                        );
                    }

                    // Batch terakhir menyerap sisa pembulatan agar total == quantity_base item.
                    $quantityBase = $i === $lastIndex
                        ? bcsub($itemBase, $allocatedBase, 3)
                        : $this->grBcRound(bcmul($row['quantity'], $conversion, 10), 3);

                    if (bccomp($quantityBase, '0', 3) <= 0) {
                        throw DomainException::validation(
                            "Jumlah batch {$batchNumber} dalam satuan dasar tidak valid."
                        );
                    }

                    $allocatedBase = bcadd($allocatedBase, $quantityBase, 3);

                    $batchId = $this->productBatchModel->insert([
                        'product_id'            => $productId,
                        'organization_id'       => $tenant['organization_id'],
                        'organization_unit_id'  => $tenant['organization_unit_id'],
                        'goods_receipt_item_id' => $itemId,
                        'batch_number'          => $batchNumber,
                        'expired_at'            => $row['expired_at'],
                        'received_quantity'     => $quantityBase,
                        'quantity_remaining'    => $quantityBase,
                        'unit_cost'             => $baseUnitCost,
                        'status'                => 'available',
                    ]);

                    if (!$batchId) {
                        $this->grFailWrite('Gagal membuat product batch.');
                    }

                    $movementId = $this->stockMovementModel->insert([
                        'product_id'           => $productId,
                        'organization_id'      => $tenant['organization_id'],
                        'organization_unit_id' => $tenant['organization_unit_id'],
                        'batch_id'             => (int) $batchId,
                        'movement_date'        => $receipt['received_date'],
                        'movement_type'        => 'in',
                        'reference_type'       => 'goods_receipt',
                        'reference_id'         => $receiptId,
                        'quantity_in'          => $quantityBase,
                        'quantity_out'         => 0,
                        'unit_cost'            => $baseUnitCost,
                        'notes'                => 'Goods Receipt ' . $receipt['receipt_number'],
                        'created_by'           => $userId,
                        'created_at'           => date('Y-m-d H:i:s'),
                    ]);

                    if (!$movementId) {
                        throw new RuntimeException('Gagal mencatat stock movement.');
                    }

                    $createdBatches[] = (int) $batchId;
                }
            }

            if ($this->goodsReceiptModel->update($receiptId, [
                'status'     => 'posted',
                'updated_by' => $userId,
            ]) === false) {
                throw new RuntimeException('Gagal memperbarui status Goods Receipt.');
            }

            $purchaseOrderStatus = $allReceived ? 'received' : 'partial';

            if ($this->purchaseOrderModel->update($purchaseOrderId, [
                'status'     => $purchaseOrderStatus,
                'updated_by' => $userId,
            ]) === false) {
                throw new RuntimeException('Gagal memperbarui status Purchase Order.');
            }

            return [
                'receipt_id'            => $receiptId,
                'receipt_number'        => $receipt['receipt_number'],
                'status'                => 'posted',
                'purchase_order_id'     => $purchaseOrderId,
                'purchase_order_status' => $purchaseOrderStatus,
                'batch_ids'             => $createdBatches,
            ];
        });
    }

    /* ------------------------------------------------------------------
     | Transaksi
     * ----------------------------------------------------------------- */

    private function grTransactional(callable $callback): mixed
    {
        // Harus dipanggil SEBELUM transBegin(); berlaku untuk transaksi berikutnya saja.
        // READ COMMITTED: tiap query membaca data yang sudah di-commit terbaru, sehingga
        // posting GR lain yang selesai selama kita menunggu lock PO terlihat oleh cek over-receipt.
        // (MySQL: butuh binlog_format=ROW, default sejak 5.7/8.0.)
        $this->db->query('SET TRANSACTION ISOLATION LEVEL READ COMMITTED');
        $this->db->transBegin();

        try {
            $result = $callback();

            if ($this->db->transStatus() === false) {
                throw new RuntimeException('Transaksi inventory gagal.');
            }

            if (!$this->db->transCommit()) {
                throw new RuntimeException('Gagal melakukan commit transaksi inventory.');
            }

            return $result;
        } catch (Throwable $e) {
            $this->db->transRollback();

            if ($e instanceof DatabaseException && (int) $e->getCode() === 1062) {
                throw new DomainException('Data duplikat (mis. nomor batch) sudah ada.', 409, [], null, $e);
            }

            throw $e;
        }
    }

    /** Untuk DBDebug=false: query gagal mengembalikan false, bukan exception. */
    private function grFailWrite(string $message): never
    {
        if ((int) ($this->db->error()['code'] ?? 0) === 1062) {
            throw DomainException::conflict('Data duplikat (mis. nomor batch) sudah ada.');
        }

        throw new RuntimeException($message);
    }

    /* ------------------------------------------------------------------
     | Normalisasi & validasi payload batch_breakdown
     * ----------------------------------------------------------------- */

    /**
     * @return array<int, list<array{batch_number:string, expired_at:?string, quantity:string}>>
     */
    private function grNormalizeBreakdown(array $breakdown, bool $requireExpiryDate = true): array
    {
        if ($breakdown === []) {
            throw DomainException::validation('Rincian batch wajib diisi.');
        }

        $normalized = [];

        foreach ($breakdown as $key => $rows) {
            $itemId = filter_var($key, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);

            if ($itemId === false) {
                throw DomainException::validation("ID item Goods Receipt '{$key}' pada rincian batch tidak valid.");
            }

            if (!is_array($rows) || $rows === []) {
                throw DomainException::validation("Rincian batch untuk receipt item {$itemId} belum tersedia.");
            }

            if (count($rows) > 50) {
                throw DomainException::validation("Rincian batch untuk receipt item {$itemId} maksimal 50 baris.");
            }

            foreach (array_values($rows) as $row) {
                if (!is_array($row)) {
                    throw DomainException::validation('Format rincian batch tidak valid.');
                }

                $batchNumber = $row['batch_number'] ?? null;
                if (!is_string($batchNumber) || trim($batchNumber) === '' || mb_strlen(trim($batchNumber)) > 50) {
                    throw DomainException::validation('Nomor batch wajib diisi (maksimal 50 karakter).');
                }
                $batchNumber = trim($batchNumber);

                $expiredAt = $row['expired_at'] ?? null;
                if ($expiredAt === '' || $expiredAt === null) {
                    if ($requireExpiryDate) {
                        throw DomainException::validation(
                            "Tanggal kedaluwarsa batch {$batchNumber} wajib diisi (format YYYY-MM-DD)."
                        );
                    }
                    $expiredAt = null;
                } elseif (!is_string($expiredAt) || !$this->grIsValidDate($expiredAt)) {
                    throw DomainException::validation(
                        "Tanggal kedaluwarsa batch {$batchNumber} tidak valid (format YYYY-MM-DD)."
                    );
                }

                $quantity = $this->grDecimal($row['quantity'] ?? null, 4, "Jumlah batch {$batchNumber}");
                if (bccomp($quantity, '0', 4) <= 0) {
                    throw DomainException::validation("Jumlah batch {$batchNumber} harus lebih besar dari nol.");
                }

                $normalized[$itemId][] = [
                    'batch_number' => $batchNumber,
                    'expired_at'   => $expiredAt,
                    'quantity'     => $quantity,
                ];
            }
        }

        return $normalized;
    }

    /* ------------------------------------------------------------------
     | Helper angka (bcmath)
     * ----------------------------------------------------------------- */

    /** quantity_base tersimpan di item GR, dinormalisasi ke skala satuan dasar. */
    private function grBaseQuantity(array $item, int $itemId): string
    {
        $raw = $item['quantity_base'] ?? null;

        if (!is_numeric($raw) || bccomp(bcadd((string) $raw, '0', 3), '0', 3) <= 0) {
            // Integritas data, bukan salah input user -> 500 generik + log.
            throw new RuntimeException("quantity_base receipt item {$itemId} tidak valid.");
        }

        return bcadd((string) $raw, '0', 3);
    }

    /** Angka >= 0 tanpa notasi ilmiah/INF, maksimal $scale desimal. */
    private function grDecimal(mixed $value, int $scale, string $label): string
    {
        if (is_int($value) || is_float($value)) {
            if (is_float($value) && !is_finite($value)) {
                throw DomainException::validation("{$label} tidak valid.");
            }
            $value = number_format((float) $value, $scale, '.', '');
        }

        if (
            !is_string($value)
            || !preg_match('/^\d{1,12}(\.\d{1,' . $scale . '})?$/', trim($value))
        ) {
            throw DomainException::validation("{$label} tidak valid (angka >= 0, maksimal {$scale} desimal).");
        }

        return bcadd(trim($value), '0', $scale);
    }

    /** Nilai dari DB (sudah tersimpan): validasi lebih longgar, error = masalah data (500). */
    private function grPositiveDecimal(mixed $value, int $scale, string $label): string
    {
        if (!is_numeric($value) || bccomp(bcadd((string) $value, '0', $scale), '0', $scale) <= 0) {
            throw new RuntimeException("{$label} tidak valid.");
        }

        return bcadd((string) $value, '0', $scale);
    }

    private function grNonNegativeDecimal(mixed $value, int $scale, string $label): string
    {
        if (!is_numeric($value) || bccomp(bcadd((string) $value, '0', $scale), '0', $scale) < 0) {
            throw new RuntimeException("{$label} tidak valid.");
        }

        return bcadd((string) $value, '0', $scale);
    }

    /** Pembulatan half-up untuk string bcmath. */
    private function grBcRound(string $number, int $scale): string
    {
        $half = '0.' . str_repeat('0', $scale) . '5';

        return bccomp($number, '0', $scale + 1) >= 0
            ? bcadd($number, $half, $scale)
            : bcsub($number, $half, $scale);
    }

    private function grIsValidDate(string $date): bool
    {
        $parsed = \DateTimeImmutable::createFromFormat('!Y-m-d', $date);

        return $parsed !== false && $parsed->format('Y-m-d') === $date;
    }
}
