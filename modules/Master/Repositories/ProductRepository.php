<?php

declare(strict_types=1);

namespace Modules\Master\Repositories;

use Config\Database;
use Modules\Core\Config\DatabaseConnect;
use Modules\Core\Exceptions\DomainException;
use LogicException;
use Modules\Master\Models\ProductModel;
use RuntimeException;
use Throwable;

class ProductRepository
{
    private const MAX_PER_PAGE = 100;

    /** Kolom yang boleh ditulis lewat repository ini. */
    private const INSERT_FIELDS = [
        'sku', 'barcode', 'name', 'category_id', 'unit_id',
        'purchase_price', 'selling_price', 'description', 'is_active',
        'created_by', 'updated_by',
    ];

    private const UPDATE_FIELDS = [
        'sku', 'barcode', 'name', 'category_id', 'unit_id',
        'purchase_price', 'selling_price', 'description', 'is_active',
        'updated_by',
    ];

    private $db;
    private ProductModel $model;

    public function __construct()
    {
        $this->db = Database::connect(config(DatabaseConnect::class)->con);
        $this->model = new ProductModel();
    }

    /**
     * Paginate katalog produk.
     *
     * @return array{items: array, total: int}
     */
    public function paginate(array $filters, int $page, int $perPage): array
    {
        $page = max(1, $page);
        $perPage = min(self::MAX_PER_PAGE, max(1, $perPage));

        $builder = $this->baseQuery();
        $this->applyFilters($builder, $filters);

        $total = (clone $builder)->countAllResults();

        $items = $builder
            ->orderBy('p.name', 'ASC')
            ->orderBy('p.id', 'ASC')
            ->limit($perPage, ($page - 1) * $perPage)
            ->get()
            ->getResultArray();

        return [
            'items' => $items,
            'total' => (int) $total,
        ];
    }

    public function findById(int $id): ?array
    {
        if ($id <= 0) {
            return null;
        }

        return $this->baseQuery()
            ->where('p.id', $id)
            ->get()
            ->getRowArray() ?: null;
    }

    /**
     * Mengambil data mentah produk melalui ProductModel.
     * Soft deleted tetap mengikuti konfigurasi ProductModel.
     */
    public function findRawById(int $id): ?array
    {
        if ($id <= 0) {
            return null;
        }

        return $this->model->find($id) ?: null;
    }

    public function findBySku(string $sku, ?int $excludeId = null): ?array
    {
        $sku = trim($sku);

        if ($sku === '') {
            return null;
        }

        $builder = $this->db->table('products')
            ->where('sku', $sku);

        if ($excludeId !== null && $excludeId > 0) {
            $builder->where('id !=', $excludeId);
        }

        return $builder->get()->getRowArray() ?: null;
    }

    /**
     * Pencarian semua produk berdasarkan barcode.
     *
     * Barcode boleh digunakan oleh lebih dari satu produk.
     * Karena itu hasil pencarian tidak boleh diasumsikan tunggal.
     *
     * $activeOnly = true digunakan untuk pencarian operasional/POS.
     */
    public function findAllByBarcode(
        string $barcode,
        bool $activeOnly = true
    ): array {
        $barcode = trim($barcode);

        if ($barcode === '') {
            return [];
        }

        $builder = $this->db->table('products')
            ->where('barcode', $barcode)
            ->where('deleted_at', null);

        if ($activeOnly) {
            $builder->where('is_active', 1);
        }

        return $builder
            ->orderBy('name', 'ASC')
            ->orderBy('id', 'ASC')
            ->get()
            ->getResultArray();
    }

    /**
     * Kompatibilitas pemanggil lama.
     *
     * PERHATIAN:
     * Jangan gunakan method ini untuk menentukan produk hasil scan barcode,
     * karena barcode dapat dimiliki lebih dari satu produk.
     *
     * Gunakan findAllByBarcode() untuk proses tersebut.
     */
    public function findByBarcode(
        string $barcode,
        ?int $excludeId = null
    ): ?array {
        $barcode = trim($barcode);

        if ($barcode === '') {
            return null;
        }

        $builder = $this->db->table('products')
            ->where('barcode', $barcode);

        if ($excludeId !== null && $excludeId > 0) {
            $builder->where('id !=', $excludeId);
        }

        return $builder
            ->orderBy('id', 'ASC')
            ->get()
            ->getRowArray() ?: null;
    }

    /**
     * @return int ID baru, atau 0 bila gagal tanpa exception.
     */
    public function insert(array $data): int
    {
        $this->assertOnlyFields($data, self::INSERT_FIELDS);

        $now = date('Y-m-d H:i:s');
        $data['created_at'] = $now;
        $data['updated_at'] = $now;

        try {
            $inserted = $this->db->table('products')->insert($data);
        } catch (Throwable $e) {
            throw $this->wrapWriteException($e);
        }

        if ($inserted === false) {
            $this->throwIfDuplicate($this->db->error());

            return 0;
        }

        return (int) $this->db->insertID();
    }

    /**
     * @return bool false bila produk tidak ada/sudah dihapus atau payload kosong.
     */
    public function update(int $id, array $data): bool
    {
        if ($id <= 0 || $data === []) {
            return false;
        }

        $this->assertOnlyFields($data, self::UPDATE_FIELDS);

        // MySQL mengembalikan 0 baris untuk "data sama" maupun "tidak ada",
        // jadi keberadaan produk dicek terpisah.
        $exists = $this->db->table('products')
            ->select('id')
            ->where('id', $id)
            ->where('deleted_at', null)
            ->get()
            ->getRowArray();

        if (!$exists) {
            return false;
        }

        $data['updated_at'] = date('Y-m-d H:i:s');

        try {
            $updated = $this->db->table('products')
                ->where('id', $id)
                ->where('deleted_at', null)
                ->update($data);
        } catch (Throwable $e) {
            throw $this->wrapWriteException($e);
        }

        if ($updated === false) {
            $this->throwIfDuplicate($this->db->error());
        }

        return (bool) $updated;
    }

    /**
     * Soft delete sekaligus menonaktifkan produk, sehingga tidak lolos
     * pemeriksaan is_active = 1 di proses lain.
     * Pemeriksaan stok/transaksi terbuka dilakukan di service.
     */
    public function softDelete(int $id): bool
    {
        if ($id <= 0) {
            return false;
        }

        $now = date('Y-m-d H:i:s');

        return (bool) $this->db->table('products')
            ->where('id', $id)
            ->where('deleted_at', null)
            ->update([
                'is_active'  => 0,
                'deleted_at' => $now,
                'updated_at' => $now,
            ]);
    }

    /**
     * Ringkasan pemakaian produk, untuk keputusan penghapusan.
     *
     * @return array{batches_with_stock: int, open_sales: int}
     */
    public function getUsageSummary(int $id): array
    {
        $batches = $this->db->table('product_batches')
            ->where('product_id', $id)
            ->where('quantity_remaining >', 0)
            ->countAllResults();

        $openSales = $this->db->table('sale_items si')
            ->join('sales s', 's.id = si.sale_id')
            ->where('si.product_id', $id)
            ->whereIn('s.status', ['draft', 'held'])
            ->select('COUNT(DISTINCT s.id) AS n', false)
            ->get()
            ->getRowArray();

        return [
            'batches_with_stock' => (int) $batches,
            'open_sales'         => (int) ($openSales['n'] ?? 0),
        ];
    }

    public function getUnitsByProductIds(array $ids): array
    {
        $ids = $this->normalizeIds($ids);

        if ($ids === []) {
            return [];
        }

        return $this->db->table('product_units pu')
            ->select(
                'pu.*, u.name AS unit_name, u.abbreviation AS unit_abbreviation'
            )
            ->join('units u', 'u.id = pu.unit_id', 'left')
            ->whereIn('pu.product_id', $ids)
            ->orderBy('pu.sort_order', 'ASC')
            ->orderBy('pu.id', 'ASC')
            ->get()
            ->getResultArray();
    }

    /**
     * Mengambil harga terbuka (is_active = 1 dan valid_to IS NULL):
     * harga yang sedang berlaku beserta harga terjadwal. Versi lama yang
     * sudah ditutup (valid_to terisi) tidak ikut; lihat
     * ProductPriceRepository::getByProductId() untuk riwayat lengkap.
     *
     * Pemilihan harga untuk transaksi memakai ProductPriceResolver.
     */
    public function getActivePricesByProductIds(array $ids): array
    {
        $ids = $this->normalizeIds($ids);

        if ($ids === []) {
            return [];
        }

        return $this->db->table('product_prices pp')
            ->select('pp.*')
            ->whereIn('pp.product_id', $ids)
            ->where('pp.is_active', 1)
            ->where('pp.valid_to', null)
            ->orderBy('pp.product_id', 'ASC')
            ->orderBy('pp.unit_id', 'ASC')
            ->orderBy('pp.min_qty', 'ASC')
            ->orderBy('pp.valid_from', 'DESC')
            ->orderBy('pp.id', 'DESC')
            ->get()
            ->getResultArray();
    }

    private function baseQuery()
    {
        return $this->db->table('products p')
            ->select('
                p.*,
                c.name AS category_name,
                u.name AS unit_name,
                u.abbreviation AS unit_abbreviation
            ')
            ->join('categories c', 'c.id = p.category_id', 'left')
            ->join('units u', 'u.id = p.unit_id', 'left')
            ->where('p.deleted_at', null);
    }

    private function applyFilters($builder, array $filters): void
    {
        if (isset($filters['search']) && trim((string) $filters['search']) !== '') {
            $search = trim((string) $filters['search']);

            $builder->groupStart()
                ->like('p.name', $search)
                ->orLike('p.sku', $search)
                ->orLike('p.barcode', $search)
                ->groupEnd();
        }

        if (
            isset($filters['category_id'])
            && $filters['category_id'] !== ''
            && (int) $filters['category_id'] > 0
        ) {
            $builder->where(
                'p.category_id',
                (int) $filters['category_id']
            );
        }

        if (
            isset($filters['is_active'])
            && $filters['is_active'] !== ''
        ) {
            $flag = $filters['is_active'];

            if (!in_array($flag, [0, 1, '0', '1', true, false], true)) {
                throw DomainException::validation(
                    'Filter is_active hanya boleh 0 atau 1.'
                );
            }

            $builder->where('p.is_active', (int) $flag);
        }
    }

    private function assertOnlyFields(array $data, array $allowed): void
    {
        $unknown = array_diff(array_keys($data), $allowed);

        if ($unknown !== []) {
            throw new LogicException(
                'Field produk tidak diizinkan: ' . implode(', ', $unknown)
            );
        }
    }

    private function throwIfDuplicate(array $error): void
    {
        if ((int) ($error['code'] ?? 0) === 1062) {
            throw DomainException::conflict(
                'SKU produk sudah digunakan (termasuk oleh produk yang sudah dihapus).'
            );
        }

        log_message('error', 'Operasi products gagal: ' . json_encode($error));
    }

    private function wrapWriteException(Throwable $e): Throwable
    {
        if ($e instanceof DomainException) {
            return $e;
        }

        for ($t = $e; $t !== null; $t = $t->getPrevious()) {
            if (
                (int) $t->getCode() === 1062
                || stripos($t->getMessage(), 'Duplicate entry') !== false
            ) {
                return DomainException::conflict(
                    'SKU produk sudah digunakan (termasuk oleh produk yang sudah dihapus).'
                );
            }
        }

        log_message('error', 'Operasi products gagal: ' . $e->getMessage());

        return new RuntimeException(
            'Terjadi kesalahan saat menyimpan produk.',
            0,
            $e
        );
    }

    /**
     * Normalisasi ID untuk query whereIn.
     */
    private function normalizeIds(array $ids): array
    {
        return array_values(array_unique(array_filter(
            array_map('intval', $ids),
            static fn (int $id): bool => $id > 0
        )));
    }
}
