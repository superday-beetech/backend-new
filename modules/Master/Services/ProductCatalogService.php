<?php

declare(strict_types=1);

namespace Modules\Master\Services;

use CodeIgniter\Database\BaseConnection;
use Config\Database;
use Modules\Core\Config\DatabaseConnect;
use Modules\Core\Exceptions\DomainException;
use Modules\Master\Models\CategoryModel;
use Modules\Master\Models\UnitModel;
use Modules\Master\Repositories\ProductAttributeRepository;
use Modules\Master\Repositories\ProductPriceRepository;
use Modules\Master\Repositories\ProductRepository;
use Modules\Master\Repositories\ProductUnitRepository;
use RuntimeException;
use Throwable;

class ProductCatalogService
{
    private BaseConnection $db;

    public function __construct(
        private ProductRepository $products = new ProductRepository(),
        private ProductUnitRepository $units = new ProductUnitRepository(),
        private ProductAttributeRepository $attributes = new ProductAttributeRepository(),
        private ProductPriceService $prices = new ProductPriceService(),
        private CategoryModel $categories = new CategoryModel(),
        private UnitModel $unitModel = new UnitModel(),
        private ProductPriceRepository $priceRepository = new ProductPriceRepository(),
    ) {
        $dbGroup = config(DatabaseConnect::class);
        $this->db = Database::connect($dbGroup->con);
    }

    // =========================================================
    // READ
    // =========================================================

    public function list(array $filters, int $page, int $perPage): array
    {
        $result = $this->products->paginate($filters, $page, $perPage);

        $result['items'] = $this->attachRelations(
            $result['items'] ?? []
        );

        return $result;
    }

    public function detail(int $id): array
    {
        $this->assertPositiveId($id, 'ID produk');

        $product = $this->products->findById($id);

        if (!$product) {
            throw DomainException::notFound('Produk tidak ditemukan.');
        }

        return $this->attachRelations([$product])[0];
    }

    public function purchaseUnits(int $id): array
    {
        $this->assertProductExists($id);

        $product = $this->products->findRawById($id);

        return [
            'product_id' => $id,
            'product_name' => $product['name'],
            'items' => $this->units->getPurchaseUnits($id),
        ];
    }

    public function prices(int $id): array
    {
        $this->assertProductExists($id);

        return [
            'product_id' => $id,
            'items' => $this->priceRepository->getByProductId($id),
        ];
    }

    public function attributes(int $id): array
    {
        $this->assertProductExists($id);

        return $this->attributes->getByProductId($id);
    }

    // =========================================================
    // CREATE
    // =========================================================

    public function create(array $data, int $userId): array
    {
        $this->validateCreatePayload($data);
        $this->assertPositiveId($userId, 'ID pengguna');

        $categoryId = $this->requirePositiveId(
            $data['category_id'] ?? null,
            'Kategori produk'
        );

        $unitId = $this->requirePositiveId(
            $data['unit_id'] ?? null,
            'Satuan dasar'
        );

        $name = trim((string) ($data['name'] ?? ''));

        if ($name === '') {
            throw DomainException::validation(
                'Nama produk wajib diisi.'
            );
        }

        $autoSku = $this->normalizeBoolean(
            $data['sku_auto_generated'] ?? false,
            'sku_auto_generated'
        );

        $dosageForm = $this->getDosageForm(
            $data['attributes'] ?? []
        );

        $this->assertCategoryExists($categoryId);
        $this->assertUnitExists($unitId);

        $prefix = $this->buildSkuPrefix(
            $categoryId,
            $dosageForm
        );

        $lockName = $autoSku
            ? $this->acquireSkuLock($prefix)
            : null;

        $productId = 0;

        try {
            $this->beginTransaction();

            try {
                if ($autoSku) {
                    $data['sku'] = $this->nextSku($prefix);
                }

                $sku = trim((string) ($data['sku'] ?? ''));

                $this->validateSkuFormat($sku, $prefix);
                $this->assertUniqueSku($sku);

                $data['sku'] = $sku;
                $data['name'] = $name;
                $data['category_id'] = $categoryId;
                $data['unit_id'] = $unitId;

                $productId = $this->insertProduct($data, $userId);

                // Satuan dasar harus tersedia sebelum satuan tambahan.
                $this->createBaseUnit($productId, $data);

                $this->saveExtraUnits(
                    $productId,
                    $data['units'] ?? []
                );

                // Harga disimpan setelah satuan tersedia.
                if (array_key_exists('prices', $data)) {
                    $this->saveExtraPrices(
                        $productId,
                        $data['prices']
                    );
                } else {
                    $this->createInitialPrice($productId, $data);
                }

                $this->saveAttributes(
                    $productId,
                    $data['attributes'] ?? [],
                    $userId
                );

                $this->commitTransaction(
                    'Transaksi pembuatan produk gagal.'
                );
            } catch (Throwable $e) {
                $this->rollbackTransaction();
                throw $e;
            }
        } finally {
            if ($lockName !== null) {
                $this->releaseSkuLock($lockName);
            }
        }

        return $this->detail($productId);
    }

    private function validateCreatePayload(array $data): void
    {
        foreach (['units', 'prices', 'attributes'] as $field) {
            if (
                array_key_exists($field, $data)
                && !is_array($data[$field])
            ) {
                throw DomainException::validation(
                    "Format data {$field} harus berupa array."
                );
            }
        }

        foreach (['units', 'prices', 'attributes'] as $field) {
            foreach (($data[$field] ?? []) as $item) {
                if (!is_array($item)) {
                    throw DomainException::validation(
                        "Terdapat item {$field} dengan format tidak valid."
                    );
                }
            }
        }
    }

    private function normalizeBoolean(
        mixed $value,
        string $field
    ): bool {
        if (
            $value === true
            || $value === 1
            || $value === '1'
            || $value === 'true'
        ) {
            return true;
        }

        if (
            $value === false
            || $value === 0
            || $value === '0'
            || $value === 'false'
        ) {
            return false;
        }

        throw DomainException::validation(
            "Nilai {$field} harus berupa boolean."
        );
    }

    private function getDosageForm(array $attributes): string
    {
        foreach ($attributes as $attribute) {
            if (!is_array($attribute)) {
                throw DomainException::validation(
                    'Format atribut produk tidak valid.'
                );
            }

            $attrType = $attribute['attr_type'] ?? null;

            if (!is_string($attrType)) {
                throw DomainException::validation(
                    'Jenis atribut harus berupa teks.'
                );
            }

            if (strtolower(trim($attrType)) !== 'pharmacy') {
                continue;
            }

            $value = $attribute['value_json'] ?? null;

            if (is_string($value)) {
                try {
                    $value = json_decode(
                        $value,
                        true,
                        512,
                        JSON_THROW_ON_ERROR
                    );
                } catch (\JsonException) {
                    throw DomainException::validation(
                        'Format value_json pada atribut pharmacy tidak valid.'
                    );
                }
            }

            if (!is_array($value)) {
                throw DomainException::validation(
                    'Data atribut pharmacy harus berupa objek JSON.'
                );
            }

            $dosageForm = trim(
                (string) ($value['dosage_form'] ?? '')
            );

            if ($dosageForm !== '') {
                return $dosageForm;
            }
        }

        return '';
    }

    // =========================================================
    // UPDATE
    // =========================================================

    public function update(int $id, array $data, int $userId): array
    {
        $this->assertPositiveId($id, 'ID produk');
        $this->assertPositiveId($userId, 'ID pengguna');

        $this->validateRelationPayloads($data);

        $current = $this->products->findRawById($id);

        if (!$current) {
            throw DomainException::notFound(
                'Produk tidak ditemukan.'
            );
        }

        if (array_key_exists('name', $data)) {
            if (
                !is_string($data['name'])
                || trim($data['name']) === ''
            ) {
                throw DomainException::validation(
                    'Nama produk tidak boleh kosong.'
                );
            }

            $data['name'] = trim($data['name']);
        }

        if (array_key_exists('barcode', $data)) {
            if (
                $data['barcode'] !== null
                && !is_string($data['barcode'])
            ) {
                throw DomainException::validation(
                    'Barcode produk harus berupa teks.'
                );
            }

            $barcode = trim((string) ($data['barcode'] ?? ''));
            $data['barcode'] = $barcode !== '' ? $barcode : null;
        }

        if (array_key_exists('category_id', $data)) {
            $categoryId = $this->requirePositiveId(
                $data['category_id'],
                'Kategori produk'
            );

            $this->assertCategoryExists($categoryId);
            $data['category_id'] = $categoryId;
        }

        if (array_key_exists('unit_id', $data)) {
            $newUnitId = $this->requirePositiveId(
                $data['unit_id'],
                'Satuan dasar'
            );

            $this->assertUnitExists($newUnitId);

            if ($newUnitId !== (int) $current['unit_id']) {
                throw DomainException::validation(
                    'Perubahan satuan dasar harus dilakukan melalui proses konversi satuan.'
                );
            }
        }

        if (array_key_exists('sku', $data)) {
            if (!is_string($data['sku'])) {
                throw DomainException::validation(
                    'SKU harus berupa teks.'
                );
            }

            $data['sku'] = trim($data['sku']);
        }

        $this->beginTransaction();

        try {
            // Mencegah perubahan produk, harga, dan satuan bersamaan.
            $this->priceRepository->lockProductForUpdate($id);

            if (array_key_exists('sku', $data)) {
                $this->assertUniqueSku($data['sku'], $id);
            }

            $update = $this->extractUpdatableFields($data);

            if ($update !== []) {
                $update['updated_by'] = $userId;

                $this->products->update($id, $update);
            }

            // Relasi yang tidak dikirim tidak disentuh.
            if (array_key_exists('units', $data)) {
                $this->saveExtraUnits($id, $data['units']);
            }

            if (array_key_exists('prices', $data)) {
                $this->saveExtraPrices($id, $data['prices']);
            }

            if (array_key_exists('attributes', $data)) {
                $this->saveAttributes(
                    $id,
                    $data['attributes'],
                    $userId
                );
            }

            $this->commitTransaction(
                'Transaksi perubahan produk gagal.'
            );
        } catch (Throwable $e) {
            $this->rollbackTransaction();

            if ($e instanceof DomainException) {
                throw $e;
            }

            log_message(
                'error',
                'Update produk ID {id} gagal: {error}',
                [
                    'id' => $id,
                    'error' => $e->getMessage(),
                ]
            );

            throw new RuntimeException(
                'Gagal memperbarui produk.',
                0,
                $e
            );
        }

        return $this->detail($id);
    }

    private function validateRelationPayloads(array $data): void
    {
        foreach (['units', 'prices', 'attributes'] as $field) {
            if (
                array_key_exists($field, $data)
                && !is_array($data[$field])
            ) {
                throw DomainException::validation(
                    "Format data {$field} harus berupa array."
                );
            }

            foreach (($data[$field] ?? []) as $item) {
                if (!is_array($item)) {
                    throw DomainException::validation(
                        "Format item {$field} tidak valid."
                    );
                }
            }
        }
    }

    // =========================================================
    // DELETE
    // =========================================================

    /**
     * Soft delete produk.
     *
     * Produk tidak dapat dihapus jika masih memiliki stok atau
     * masih digunakan dalam transaksi draft/ditahan.
     *
     * Harga terbuka ditutup sebelum produk dinonaktifkan.
     */
    public function delete(int $id): void
    {
        $this->assertPositiveId($id, 'ID produk');
        $this->assertProductExists($id);

        $this->beginTransaction();

        try {
            $this->priceRepository->lockProductForUpdate($id);

            $usage = $this->products->getUsageSummary($id);

            if ((int) ($usage['batches_with_stock'] ?? 0) > 0) {
                throw DomainException::conflict(
                    'Produk masih memiliki stok pada '
                    . $usage['batches_with_stock']
                    . ' batch. Habiskan atau lakukan penyesuaian stok terlebih dahulu.'
                );
            }

            if ((int) ($usage['open_sales'] ?? 0) > 0) {
                throw DomainException::conflict(
                    'Produk masih ada di '
                    . $usage['open_sales']
                    . ' transaksi draft atau ditahan.'
                );
            }

            $openPrices = $this->priceRepository->getOpenByProductId($id);

            foreach ($openPrices as $row) {
                if (!$this->priceRepository->closeNow($row)) {
                    throw new RuntimeException(
                        'Gagal menutup harga terbuka produk.'
                    );
                }
            }

            if (!$this->products->softDelete($id)) {
                throw new RuntimeException(
                    'Gagal menghapus produk.'
                );
            }

            $this->commitTransaction(
                'Transaksi penghapusan produk gagal.'
            );
        } catch (Throwable $e) {
            $this->rollbackTransaction();

            if ($e instanceof DomainException) {
                throw $e;
            }

            log_message(
                'error',
                'Hapus produk ID {id} gagal: {error}',
                [
                    'id' => $id,
                    'error' => $e->getMessage(),
                ]
            );

            throw new RuntimeException(
                'Gagal menghapus produk.',
                0,
                $e
            );
        }
    }

    // =========================================================
    // SKU
    // =========================================================

    private function buildSkuPrefix(
        int $categoryId,
        string $dosageForm = ''
    ): string {
        $category = $this->db->table('categories')
            ->select('module, type')
            ->where('id', $categoryId)
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        if (!$category) {
            throw DomainException::validation(
                'Kategori produk tidak ditemukan atau tidak aktif.'
            );
        }

        $module = strtolower(trim((string) $category['module']));
        $type = strtolower(trim((string) $category['type']));

        if ($module === '' || $type === '') {
            throw DomainException::validation(
                'Modul dan tipe kategori wajib diisi.'
            );
        }

        if ($module === 'master') {
            return $this->buildMasterSkuPrefix(
                $type,
                $dosageForm
            );
        }

        $moduleCodes = [
            'inventory' => 'INV',
            'procurement' => 'PRO',
            'distribution' => 'DST',
            'pos' => 'POS',
        ];

        $moduleCode = $moduleCodes[$module]
            ?? $this->makeSkuCode($module);

        $categoryCodes = [
            'obat' => 'OBT',
            'alkes' => 'ALK',
            'alat_kesehatan' => 'ALK',
            'bahan_baku' => 'BAH',
            'barang_jadi' => 'JAD',
            'barang_dagang' => 'DAG',
        ];

        $categoryCode = $categoryCodes[$type]
            ?? $this->makeSkuCode($type);

        return $moduleCode . '-' . $categoryCode;
    }

    private function buildMasterSkuPrefix(
        string $categoryType,
        string $dosageForm
    ): string {
        $categoryTypes = [
            'obat' => 'OBT',
            'alkes' => 'ALK',
            'alat_kesehatan' => 'ALK',
        ];

        $categoryCode = $categoryTypes[$categoryType] ?? null;

        if ($categoryCode === null) {
            throw DomainException::validation(
                'Tipe kategori Master belum memiliki kode SKU.'
            );
        }

        $dosageForms = [
            'tablet' => 'TAB',
            'kaplet' => 'KPL',
            'kapsul' => 'KPS',
            'sirup' => 'SYR',
            'syrup' => 'SYR',
            'krim' => 'CRM',
            'cream' => 'CRM',
            'salep' => 'OIN',
            'ointment' => 'OIN',
            'gel' => 'GEL',
            'drop' => 'DRP',
            'drops' => 'DRP',
            'tetes' => 'DRP',
            'injeksi' => 'INJ',
            'suspensi' => 'SUS',
            'serbuk' => 'PWD',
            'powder' => 'PWD',
            'larutan' => 'SOL',
            'solution' => 'SOL',
            'botol' => 'BOT',
            'inhaler' => 'INH',
            'lotion' => 'LOT',
        ];

        $form = strtolower(trim($dosageForm));
        $formCode = $dosageForms[$form] ?? null;

        if ($formCode === null) {
            throw DomainException::validation(
                'Bentuk sediaan belum memiliki kode SKU.'
            );
        }

        return $categoryCode . '-' . $formCode;
    }

    private function makeSkuCode(string $value): string
    {
        $value = strtoupper(trim($value));
        $value = preg_replace('/[^A-Z0-9]/', '', $value) ?? '';

        if ($value === '') {
            throw DomainException::validation(
                'Kode SKU tidak dapat dibentuk dari data kategori.'
            );
        }

        return substr(str_pad($value, 3, 'X'), 0, 3);
    }

    private function validateSkuFormat(
        string $sku,
        string $prefix
    ): void {
        $pattern = '/^'
            . preg_quote($prefix, '/')
            . '-[0-9]{3,}$/';

        if (!preg_match($pattern, $sku)) {
            throw DomainException::validation(
                'SKU tidak sesuai dengan modul dan kategori produk.'
            );
        }
    }

    private function acquireSkuLock(string $prefix): string
    {
        $lockName = 'acn_sku_'
            . substr(hash('sha256', $prefix), 0, 48);

        $result = $this->db->query(
            'SELECT GET_LOCK(?, 10) AS acquired',
            [$lockName]
        )->getRowArray();

        if ((int) ($result['acquired'] ?? 0) !== 1) {
            throw DomainException::conflict(
                'Generator SKU sedang digunakan. Silakan coba kembali.'
            );
        }

        return $lockName;
    }

    private function releaseSkuLock(string $lockName): void
    {
        try {
            $this->db->query(
                'SELECT RELEASE_LOCK(?)',
                [$lockName]
            );
        } catch (Throwable $e) {
            log_message(
                'error',
                'Gagal melepas SKU lock {lock}: {error}',
                [
                    'lock' => $lockName,
                    'error' => $e->getMessage(),
                ]
            );
        }
    }

    private function nextSku(string $prefix): string
    {
        $pattern = '^'
            . preg_quote($prefix, '/')
            . '-[0-9]{3,}$';

        $row = $this->db->query(
            'SELECT MAX(CAST(SUBSTRING(sku, ?) AS UNSIGNED)) AS last_number
             FROM products
             WHERE sku REGEXP ?',
            [
                strlen($prefix) + 2,
                $pattern,
            ]
        )->getRowArray();

        $next = (int) ($row['last_number'] ?? 0) + 1;

        return $prefix . '-'
            . str_pad((string) $next, 3, '0', STR_PAD_LEFT);
    }

    public function previewSku(
        int $categoryId,
        string $dosageForm = ''
    ): string {
        $this->assertPositiveId($categoryId, 'ID kategori');

        $prefix = $this->buildSkuPrefix(
            $categoryId,
            $dosageForm
        );

        $lockName = $this->acquireSkuLock($prefix);

        try {
            return $this->nextSku($prefix);
        } finally {
            $this->releaseSkuLock($lockName);
        }
    }

    // =========================================================
    // GUARDS
    // =========================================================

    private function assertProductExists(int $id): void
    {
        if (!$this->products->findRawById($id)) {
            throw DomainException::notFound(
                'Produk tidak ditemukan.'
            );
        }
    }

    private function assertUniqueSku(
        string $sku,
        ?int $excludeId = null
    ): void {
        if ($this->products->findBySku(trim($sku), $excludeId)) {
            throw DomainException::conflict(
                'SKU produk sudah digunakan.'
            );
        }
    }

    private function assertUniqueBarcode(
        ?string $barcode,
        ?int $excludeId = null
    ): void {
        if ($barcode === null || trim($barcode) === '') {
            return;
        }

        if (
            $this->products->findByBarcode(
                trim($barcode),
                $excludeId
            )
        ) {
            throw DomainException::conflict(
                'Barcode produk sudah digunakan.'
            );
        }
    }

    private function assertCategoryExists(int $categoryId): void
    {
        if (!$this->categories->find($categoryId)) {
            throw DomainException::validation(
                'Kategori produk tidak ditemukan.'
            );
        }
    }

    private function assertUnitExists(int $unitId): void
    {
        if (!$this->unitModel->find($unitId)) {
            throw DomainException::validation(
                'Satuan dasar tidak ditemukan.'
            );
        }
    }

    private function assertPositiveId(
        int $id,
        string $label
    ): void {
        if ($id <= 0) {
            throw DomainException::validation(
                "{$label} tidak valid."
            );
        }
    }

    private function requirePositiveId(
        mixed $value,
        string $label
    ): int {
        $id = filter_var(
            $value,
            FILTER_VALIDATE_INT,
            ['options' => ['min_range' => 1]]
        );

        if ($id === false) {
            throw DomainException::validation(
                "{$label} tidak valid."
            );
        }

        return (int) $id;
    }

    // =========================================================
    // PRODUCT
    // =========================================================

    private function insertProduct(
        array $data,
        int $userId
    ): int {
        $id = $this->products->insert([
            'sku' => trim((string) $data['sku']),
            'barcode' => !empty($data['barcode'])
                ? trim((string) $data['barcode'])
                : null,
            'name' => trim((string) $data['name']),
            'category_id' => (int) $data['category_id'],
            'unit_id' => (int) $data['unit_id'],
            'purchase_price' => $data['purchase_price'] ?? 0,
            'selling_price' => $data['selling_price'] ?? 0,
            'description' => $data['description'] ?? null,
            'is_active' => (int) ($data['is_active'] ?? 1),
            'created_by' => $userId,
            'updated_by' => $userId,
        ]);

        if ((int) $id <= 0) {
            throw new RuntimeException(
                'Gagal menyimpan produk.'
            );
        }

        return (int) $id;
    }

    // =========================================================
    // PRODUCT UNITS
    // =========================================================

    private function createBaseUnit(
        int $productId,
        array $data
    ): void {
        $barcode = !empty($data['barcode'])
            ? trim((string) $data['barcode'])
            : null;

        $this->units->upsert(
            $productId,
            (int) $data['unit_id'],
            [
                'product_id' => $productId,
                'unit_id' => (int) $data['unit_id'],
                'conversion_factor' => '1',
                'barcode' => $barcode,
                'is_base' => 1,
                'is_purchase_unit' => 1,
                'is_sale_unit' => 1,
                'is_active' => 1,
                'sort_order' => 0,
                'updated_at' => date('Y-m-d H:i:s'),
            ]
        );
    }

    private function saveExtraUnits(
        int $productId,
        array $units
    ): void {
        $product = $this->products->findRawById($productId);

        if (!$product) {
            throw DomainException::notFound(
                'Produk tidak ditemukan.'
            );
        }

        $baseUnitId = (int) $product['unit_id'];

        $existingUnits = $this->units->getByProductId($productId);

        $existingUnitById = [];
        $previouslyActiveExtraUnitIds = [];

        foreach ($existingUnits as $existingUnit) {
            $existingUnitId = (int) $existingUnit['unit_id'];

            $existingUnitById[$existingUnitId] = $existingUnit;

            if (
                (int) $existingUnit['is_active'] === 1
                && (int) $existingUnit['is_base'] === 0
            ) {
                $previouslyActiveExtraUnitIds[] = $existingUnitId;
            }
        }

        // Satuan dasar selalu dipertahankan, meskipun tidak dikirim frontend.
        $keepUnitIds = [$baseUnitId => true];
        $keepActiveUnitIds = [$baseUnitId => true];

        foreach ($units as $item) {
            if (!is_array($item)) {
                throw DomainException::validation(
                    'Format satuan produk tidak valid.'
                );
            }

            $factor = $this->validateUnitPayload($item);

            $unitId = (int) $item['unit_id'];
            $isBase = (int) ($item['is_base'] ?? 0);
            $isActive = (int) ($item['is_active'] ?? 1);

            if (isset($keepUnitIds[$unitId]) && $unitId !== $baseUnitId) {
                throw DomainException::validation(
                    "Satuan ID {$unitId} dikirim lebih dari satu kali."
                );
            }

            if ($unitId === $baseUnitId && $isBase !== 1) {
                throw DomainException::validation(
                    'Satuan dasar tidak boleh dikirim sebagai satuan tambahan.'
                );
            }

            if ($isBase === 1 && $unitId !== $baseUnitId) {
                throw DomainException::validation(
                    'Satuan dasar harus sama dengan products.unit_id.'
                );
            }

            if ($isBase === 1 && $isActive !== 1) {
                throw DomainException::validation(
                    'Satuan dasar produk harus tetap aktif.'
                );
            }

            $existingUnit = $existingUnitById[$unitId] ?? null;

            if (
                $isBase === 1
                && (
                    $existingUnit === null
                    || (int) ($existingUnit['is_base'] ?? 0) !== 1
                )
            ) {
                $this->units->resetBaseFlag($productId);
            }

            $this->units->upsert(
                $productId,
                $unitId,
                $this->buildUnitPayload(
                    $productId,
                    $item,
                    $factor
                )
            );

            $keepUnitIds[$unitId] = true;

            if ($isActive === 1) {
                $keepActiveUnitIds[$unitId] = true;
            }
        }

        $keepUnitIds = array_keys($keepUnitIds);
        $keepActiveUnitIds = array_keys($keepActiveUnitIds);

        $deactivatedUnitIds = array_values(
            array_diff(
                $previouslyActiveExtraUnitIds,
                $keepActiveUnitIds
            )
        );

        // Tutup harga sebelum satuan dinonaktifkan.
        if ($deactivatedUnitIds !== []) {
            $this->prices->closeForUnits(
                $productId,
                $deactivatedUnitIds
            );
        }

        // Satuan dasar masuk keepUnitIds, sehingga tidak ikut dinonaktifkan.
        $this->units->deactivateExcept(
            $productId,
            $keepUnitIds
        );
    }

    /**
     * Validasi dan normalisasi conversion_factor.
     *
     * Return berupa string desimal yang sudah dinormalisasi.
     */
    private function validateUnitPayload(array $item): string
    {
        $unitId = filter_var(
            $item['unit_id'] ?? null,
            FILTER_VALIDATE_INT,
            ['options' => ['min_range' => 1]]
        );

        if ($unitId === false) {
            throw DomainException::validation(
                'ID satuan produk tidak valid.'
            );
        }

        $factor = $item['conversion_factor'] ?? null;

        if (
            !is_string($factor)
            && !is_int($factor)
            && !is_float($factor)
        ) {
            throw DomainException::validation(
                'Faktor konversi harus berupa angka.'
            );
        }

        if (is_float($factor) && !is_finite($factor)) {
            throw DomainException::validation(
                'Faktor konversi tidak valid.'
            );
        }

        $factor = trim((string) $factor);

        if (
            !preg_match(
                '/^(?:0|[1-9]\d{0,11})(?:\.\d{1,6})?$/',
                $factor
            )
        ) {
            throw DomainException::validation(
                'Faktor konversi maksimal 12 digit integer dan 6 angka desimal.'
            );
        }

        if (!$this->isPositiveDecimal($factor)) {
            throw DomainException::validation(
                'Faktor konversi harus lebih besar dari nol.'
            );
        }

        $this->assertUnitExists((int) $unitId);

        foreach (
            [
                'is_base',
                'is_purchase_unit',
                'is_sale_unit',
                'is_active',
            ] as $flag
        ) {
            if (!array_key_exists($flag, $item)) {
                continue;
            }

            if (
                !in_array(
                    $item[$flag],
                    [0, 1, '0', '1', true, false],
                    true
                )
            ) {
                throw DomainException::validation(
                    "Nilai {$flag} harus berupa 0 atau 1."
                );
            }
        }

        if (
            (int) ($item['is_base'] ?? 0) === 1
            && $this->normalizeDecimal($factor) !== '1'
        ) {
            throw DomainException::validation(
                'Faktor konversi satuan dasar harus 1.'
            );
        }

        if (
            array_key_exists('barcode', $item)
            && $item['barcode'] !== null
            && !is_string($item['barcode'])
        ) {
            throw DomainException::validation(
                'Barcode satuan harus berupa teks.'
            );
        }

        if (array_key_exists('sort_order', $item)) {
            $sortOrder = filter_var(
                $item['sort_order'],
                FILTER_VALIDATE_INT
            );

            if (
                $sortOrder === false
                || $sortOrder < 0
                || $sortOrder > 65535
            ) {
                throw DomainException::validation(
                    'Urutan satuan tidak valid.'
                );
            }
        }

        return $this->normalizeDecimal($factor);
    }

    private function isPositiveDecimal(string $value): bool
    {
        return preg_match('/[1-9]/', str_replace('.', '', $value)) === 1;
    }

    /**
     * Menghapus nol yang tidak signifikan hanya pada bagian desimal.
     * Contoh: 100.000 -> 100, 1.000 -> 1, 0.5000 -> 0.5.
     */
    private function normalizeDecimal(string $value): string
    {
        if (!str_contains($value, '.')) {
            return $value;
        }

        [$integer, $fraction] = explode('.', $value, 2);

        $fraction = rtrim($fraction, '0');

        return $fraction === ''
            ? $integer
            : $integer . '.' . $fraction;
    }

    private function buildUnitPayload(
        int $productId,
        array $item,
        string $factor
    ): array {
        return [
            'product_id' => $productId,
            'unit_id' => (int) $item['unit_id'],
            'conversion_factor' => $factor,
            'barcode' => !empty($item['barcode'])
                ? trim((string) $item['barcode'])
                : null,
            'is_base' => (int) ($item['is_base'] ?? 0),
            'is_purchase_unit' => (int) ($item['is_purchase_unit'] ?? 0),
            'is_sale_unit' => (int) ($item['is_sale_unit'] ?? 1),
            'is_active' => (int) ($item['is_active'] ?? 1),
            'sort_order' => (int) ($item['sort_order'] ?? 0),
            'updated_at' => date('Y-m-d H:i:s'),
        ];
    }

    // =========================================================
    // PRODUCT PRICES
    // =========================================================

    private function createInitialPrice(
        int $productId,
        array $data
    ): void {
        $price = $data['selling_price'] ?? '0';

        if (
            !is_numeric($price)
            || !is_finite((float) $price)
            || (float) $price <= 0
        ) {
            return;
        }

        $this->prices->saveMany(
            $productId,
            [[
                'unit_id' => (int) $data['unit_id'],
                'customer_type' => null,
                'min_qty' => '1',
                'price' => (string) $price,
                'is_active' => 1,
            ]]
        );
    }

    private function saveExtraPrices(
        int $productId,
        array $prices
    ): void {
        $this->prices->saveMany($productId, $prices);
    }

    // =========================================================
    // PRODUCT ATTRIBUTES
    // =========================================================

    private function saveAttributes(
        int $productId,
        array $attributes,
        int $userId
    ): void {
        $keepIds = [];
        $seenIds = [];

        foreach ($attributes as $item) {
            if (!is_array($item)) {
                throw DomainException::validation(
                    'Format atribut produk tidak valid.'
                );
            }

            if (
                !isset($item['attr_type'])
                || !is_string($item['attr_type'])
            ) {
                throw DomainException::validation(
                    'Jenis atribut harus berupa teks.'
                );
            }

            $attrType = trim($item['attr_type']);
            $normalizedType = strtolower($attrType);

            if (
                $attrType === ''
                || in_array($normalizedType, ['unit', 'price'], true)
            ) {
                throw DomainException::validation(
                    'Jenis atribut produk tidak valid.'
                );
            }

            if (mb_strlen($attrType) > 30) {
                throw DomainException::validation(
                    'Jenis atribut maksimal 30 karakter.'
                );
            }

            $payload = [
                'attr_type' => $attrType,
                'attr_group' => $item['attr_group'] ?? null,
                'title' => $item['title'] ?? null,
                'content' => $item['content'] ?? null,
                'severity' => $item['severity'] ?? null,
                'value_num' => $item['value_num'] ?? null,
                'value_num_2' => $item['value_num_2'] ?? null,
                'value_json' => $item['value_json'] ?? null,
                'ref_id' => $item['ref_id'] ?? null,
                'ref_type' => $item['ref_type'] ?? null,
                'is_primary' => $item['is_primary'] ?? 0,
                'is_active' => $item['is_active'] ?? 1,
                'sort_order' => $item['sort_order'] ?? 0,
            ];

            if (array_key_exists('id', $item)) {
                $attributeId = filter_var(
                    $item['id'],
                    FILTER_VALIDATE_INT,
                    ['options' => ['min_range' => 1]]
                );

                if ($attributeId === false) {
                    throw DomainException::validation(
                        'ID atribut produk tidak valid.'
                    );
                }

                $attributeId = (int) $attributeId;

                if (isset($seenIds[$attributeId])) {
                    throw DomainException::validation(
                        "Atribut ID {$attributeId} dikirim lebih dari satu kali."
                    );
                }

                if (
                    !$this->attributes->existsForProduct(
                        $attributeId,
                        $productId
                    )
                ) {
                    throw DomainException::validation(
                        'Atribut tidak ditemukan pada produk ini.'
                    );
                }

                $this->attributes->updateForProduct(
                    $attributeId,
                    $productId,
                    $payload
                );

                $keepIds[] = $attributeId;
                $seenIds[$attributeId] = true;

                continue;
            }

            $payload['product_id'] = $productId;
            $payload['created_by'] = $userId;

            $attributeId = $this->attributes->insert($payload);

            if ((int) $attributeId <= 0) {
                throw new RuntimeException(
                    'Gagal menyimpan atribut produk.'
                );
            }

            $keepIds[] = (int) $attributeId;
        }

        // Full sync: atribut yang tidak dikirim akan dinonaktifkan.
        $this->attributes->deactivateExcept(
            $productId,
            $keepIds
        );
    }

    // =========================================================
    // RESPONSE RELATIONS
    // =========================================================

    private function attachRelations(array $products): array
    {
        if ($products === []) {
            return [];
        }

        $ids = array_map(
            static fn (array $product): int => (int) $product['id'],
            $products
        );

        $units = $this->groupByProduct(
            $this->products->getUnitsByProductIds($ids)
        );

        $prices = $this->groupByProduct(
            $this->products->getActivePricesByProductIds($ids)
        );

        foreach ($products as &$product) {
            $id = (int) $product['id'];

            $product['units'] = $units[$id] ?? [];
            $product['prices'] = $prices[$id] ?? [];
        }

        unset($product);

        return $products;
    }

    private function groupByProduct(array $rows): array
    {
        $map = [];

        foreach ($rows as $row) {
            $map[(int) $row['product_id']][] = $row;
        }

        return $map;
    }

    private function extractUpdatableFields(array $data): array
    {
        $allowed = [
            'sku',
            'barcode',
            'name',
            'category_id',
            'unit_id',
            'purchase_price',
            'selling_price',
            'description',
            'is_active',
        ];

        return array_intersect_key(
            $data,
            array_flip($allowed)
        );
    }

    // =========================================================
    // TRANSACTION HELPERS
    // =========================================================

    private function beginTransaction(): void
    {
        if (!$this->db->transBegin()) {
            throw new RuntimeException(
                'Tidak dapat memulai transaksi database.'
            );
        }
    }

    private function commitTransaction(string $message): void
    {
        if ($this->db->transStatus() === false) {
            throw new RuntimeException($message);
        }

        if (!$this->db->transCommit()) {
            throw new RuntimeException($message);
        }
    }

    private function rollbackTransaction(): void
    {
        if ($this->db->transDepth > 0) {
            $this->db->transRollback();
        }
    }
}
