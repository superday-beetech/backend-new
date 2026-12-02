<?php

declare(strict_types=1);

namespace Modules\Master\Repositories;

use Config\Database;
use Modules\Core\Config\DatabaseConnect;
use RuntimeException;
use Throwable;

class ProductAttributeRepository
{
    private const TABLE = 'product_attributes';

    private const WRITABLE_FIELDS = [
        'attr_type',
        'attr_group',
        'title',
        'content',
        'severity',
        'value_num',
        'value_num_2',
        'value_json',
        'ref_id',
        'ref_type',
        'is_primary',
        'is_active',
        'sort_order',
    ];

    private $db;

    private DatabaseConnect $dbGroup;

    public function __construct()
    {
        $this->dbGroup = config(DatabaseConnect::class);

        $this->db = Database::connect($this->dbGroup->con);
    }

    /**
     * Insert atribut produk.
     *
     * product_id wajib ditentukan oleh pemanggil.
     * created_at dan updated_at dikelola repository.
     */
    public function insert(array $payload): int
    {
        $productId = $this->normalizeId(
            $payload['product_id'] ?? null,
            'Produk'
        );

        $createdBy = $this->normalizeNullableId(
            $payload['created_by'] ?? null,
            'Pembuat'
        );

        $data = $this->normalizePayload($payload, true);

        $now = date('Y-m-d H:i:s');

        $data['product_id'] = $productId;
        $data['created_by'] = $createdBy;
        $data['created_at'] = $now;
        $data['updated_at'] = $now;

        try {
            $inserted = $this->db
                ->table(self::TABLE)
                ->insert($data);

            if (!$inserted) {
                throw new RuntimeException(
                    'Gagal menyimpan atribut produk.'
                );
            }

            $id = (int) $this->db->insertID();

            if ($id <= 0) {
                throw new RuntimeException(
                    'ID atribut produk tidak berhasil diperoleh setelah insert.'
                );
            }

            return $id;
        } catch (Throwable $e) {
            if ($e instanceof RuntimeException) {
                throw $e;
            }

            throw new RuntimeException(
                'Terjadi kesalahan saat menyimpan atribut produk.',
                0,
                $e
            );
        }
    }

    /**
     * Memeriksa kepemilikan atribut oleh produk.
     */
    public function existsForProduct(
        int $id,
        int $productId
    ): bool {
        $this->assertPositiveId($id, 'Atribut');
        $this->assertPositiveId($productId, 'Produk');

        return $this->db
            ->table(self::TABLE)
            ->where('id', $id)
            ->where('product_id', $productId)
            ->countAllResults() > 0;
    }

    /**
     * Update atribut dengan pembatasan kepemilikan produk.
     *
     * id, product_id, created_by, dan created_at
     * tidak dapat diubah melalui method ini.
     */
    public function updateForProduct(
        int $id,
        int $productId,
        array $payload
    ): bool {
        $this->assertPositiveId($id, 'Atribut');
        $this->assertPositiveId($productId, 'Produk');

        $data = $this->normalizePayload($payload, false);

        if ($data === []) {
            throw new RuntimeException(
                'Tidak ada data atribut yang dapat diperbarui.'
            );
        }

        $data['updated_at'] = date('Y-m-d H:i:s');

        $updated = $this->db
            ->table(self::TABLE)
            ->where('id', $id)
            ->where('product_id', $productId)
            ->update($data);

        if (!$updated) {
            throw new RuntimeException(
                'Gagal memperbarui atribut produk.'
            );
        }

        return true;
    }

    /**
     * Menonaktifkan atribut aktif yang tidak termasuk keepIds.
     *
     * keepIds kosong berarti seluruh atribut aktif produk
     * akan dinonaktifkan.
     */
    public function deactivateExcept(
        int $productId,
        array $keepIds = []
    ): bool {
        $this->assertPositiveId($productId, 'Produk');

        $normalizedIds = [];

        foreach ($keepIds as $id) {
            $normalizedId = $this->normalizeId($id, 'Atribut');
            $normalizedIds[$normalizedId] = $normalizedId;
        }

        $normalizedIds = array_values($normalizedIds);

        if ($normalizedIds !== []) {
            $ownedIds = $this->db
                ->table(self::TABLE)
                ->select('id')
                ->where('product_id', $productId)
                ->whereIn('id', $normalizedIds)
                ->get()
                ->getResultArray();

            $ownedIdMap = [];

            foreach ($ownedIds as $row) {
                $ownedIdMap[(int) $row['id']] = true;
            }

            foreach ($normalizedIds as $id) {
                if (!isset($ownedIdMap[$id])) {
                    throw new RuntimeException(
                        "Atribut {$id} bukan milik produk {$productId}."
                    );
                }
            }
        }

        $builder = $this->db
            ->table(self::TABLE)
            ->where('product_id', $productId)
            ->where('is_active', 1);

        if ($normalizedIds !== []) {
            $builder->whereNotIn('id', $normalizedIds);
        }

        $updated = $builder->update([
            'is_active'  => 0,
            'updated_at' => date('Y-m-d H:i:s'),
        ]);

        if (!$updated) {
            throw new RuntimeException(
                'Gagal menonaktifkan atribut produk.'
            );
        }

        return true;
    }

    /**
     * Mengambil seluruh atribut aktif produk.
     */
    public function getByProductId(int $productId): array
    {
        $this->assertPositiveId($productId, 'Produk');

        return $this->db
            ->table(self::TABLE)
            ->where('product_id', $productId)
            ->where('is_active', 1)
            ->orderBy('sort_order', 'ASC')
            ->orderBy('id', 'ASC')
            ->get()
            ->getResultArray();
    }

    /**
     * Normalisasi payload sesuai kolom aktual database.
     */
    private function normalizePayload(
        array $payload,
        bool $forInsert
    ): array {
        unset(
            $payload['id'],
            $payload['product_id'],
            $payload['created_at'],
            $payload['updated_at']
        );

        if (!$forInsert) {
            unset($payload['created_by']);
        }

        $unknownFields = array_diff(
            array_keys($payload),
            array_merge(
                self::WRITABLE_FIELDS,
                $forInsert ? ['created_by'] : []
            )
        );

        if ($unknownFields !== []) {
            throw new RuntimeException(
                'Payload atribut mengandung field yang tidak diizinkan: '
                . implode(', ', $unknownFields)
            );
        }

        if (
            $forInsert
            && (
                !isset($payload['attr_type'])
                || !is_string($payload['attr_type'])
                || trim($payload['attr_type']) === ''
            )
        ) {
            throw new RuntimeException(
                'Jenis atribut wajib diisi.'
            );
        }

        $data = [];

        $stringFields = [
            'attr_type' => 30,
            'attr_group' => 30,
            'title' => 200,
            'severity' => 20,
            'ref_type' => 30,
        ];

        foreach ($stringFields as $field => $maxLength) {
            if (!array_key_exists($field, $payload)) {
                continue;
            }

            $value = $payload[$field];

            if ($value === null) {
                if ($field === 'attr_type') {
                    throw new RuntimeException(
                        'Jenis atribut tidak boleh kosong.'
                    );
                }

                $data[$field] = null;
                continue;
            }

            if (!is_string($value)) {
                throw new RuntimeException(
                    "Field {$field} harus berupa teks."
                );
            }

            $value = trim($value);

            if ($field === 'attr_type' && $value === '') {
                throw new RuntimeException(
                    'Jenis atribut tidak boleh kosong.'
                );
            }

            if (mb_strlen($value) > $maxLength) {
                throw new RuntimeException(
                    "Field {$field} maksimal {$maxLength} karakter."
                );
            }

            $data[$field] = $value;
        }

        if (array_key_exists('content', $payload)) {
            if (
                $payload['content'] !== null
                && !is_string($payload['content'])
            ) {
                throw new RuntimeException(
                    'Content atribut harus berupa teks atau null.'
                );
            }

            $data['content'] = $payload['content'];
        }

        foreach (['value_num', 'value_num_2'] as $field) {
            if (!array_key_exists($field, $payload)) {
                continue;
            }

            $data[$field] = $this->normalizeDecimal(
                $payload[$field],
                $field
            );
        }

        if (array_key_exists('value_json', $payload)) {
            $data['value_json'] = $this->normalizeJson(
                $payload['value_json']
            );
        }

        if (array_key_exists('ref_id', $payload)) {
            $data['ref_id'] = $this->normalizeNullableId(
                $payload['ref_id'],
                'Referensi'
            );
        }

        foreach (['is_primary', 'is_active'] as $field) {
            if (array_key_exists($field, $payload)) {
                $data[$field] = $this->normalizeFlag(
                    $payload[$field],
                    $field
                );
            }
        }

        if (array_key_exists('sort_order', $payload)) {
            $sortOrder = filter_var(
                $payload['sort_order'],
                FILTER_VALIDATE_INT
            );

            if (
                $sortOrder === false
                || $sortOrder < 0
                || $sortOrder > 65535
            ) {
                throw new RuntimeException(
                    'Sort order harus berupa bilangan bulat antara 0 dan 65535.'
                );
            }

            $data['sort_order'] = $sortOrder;
        }

        return $data;
    }

    /**
     * Normalisasi JSON native database.
     *
     * Mendukung:
     * - array PHP
     * - object PHP
     * - string JSON valid
     * - null
     */
    private function normalizeJson(mixed $value): ?string
    {
        if ($value === null) {
            return null;
        }

        if (is_array($value) || is_object($value)) {
            try {
                return json_encode(
                    $value,
                    JSON_THROW_ON_ERROR | JSON_UNESCAPED_UNICODE
                );
            } catch (Throwable $e) {
                throw new RuntimeException(
                    'Nilai JSON atribut tidak dapat dienkode.',
                    0,
                    $e
                );
            }
        }

        if (!is_string($value)) {
            throw new RuntimeException(
                'Value JSON harus berupa array, object, string JSON, atau null.'
            );
        }

        try {
            json_decode(
                $value,
                false,
                512,
                JSON_THROW_ON_ERROR
            );
        } catch (Throwable $e) {
            throw new RuntimeException(
                'Format JSON atribut tidak valid.',
                0,
                $e
            );
        }

        return $value;
    }

    /**
     * Normalisasi DECIMAL(18,3) tanpa float.
     */
    private function normalizeDecimal(
        mixed $value,
        string $field
    ): ?string {
        if ($value === null) {
            return null;
        }

        if (
            !is_string($value)
            && !is_int($value)
            && !is_float($value)
        ) {
            throw new RuntimeException(
                "Field {$field} harus berupa angka atau null."
            );
        }

        if (is_float($value) && !is_finite($value)) {
            throw new RuntimeException(
                "Field {$field} tidak valid."
            );
        }

        $value = trim((string) $value);

        if (!preg_match('/^-?\d+(?:\.\d{1,3})?$/', $value)) {
            throw new RuntimeException(
                "Field {$field} harus berupa angka dengan maksimal 3 desimal."
            );
        }

        $unsigned = ltrim($value, '-');

        [$integer, $fraction] = array_pad(
            explode('.', $unsigned, 2),
            2,
            ''
        );

        $integer = ltrim($integer, '0');
        $integer = $integer === '' ? '0' : $integer;

        if (strlen($integer) > 15) {
            throw new RuntimeException(
                "Field {$field} melebihi batas DECIMAL(18,3)."
            );
        }

        return $value;
    }

    /**
     * Normalisasi flag 0/1.
     */
    private function normalizeFlag(
        mixed $value,
        string $field
    ): int {
        if (
            $value === 1
            || $value === '1'
            || $value === true
        ) {
            return 1;
        }

        if (
            $value === 0
            || $value === '0'
            || $value === false
        ) {
            return 0;
        }

        throw new RuntimeException(
            "Field {$field} hanya boleh bernilai 0 atau 1."
        );
    }

    /**
     * Validasi ID positif.
     */
    private function normalizeId(
        mixed $value,
        string $field
    ): int {
        if (
            !is_int($value)
            && !(
                is_string($value)
                && preg_match('/^[1-9]\d*$/', $value)
            )
        ) {
            throw new RuntimeException(
                "ID {$field} tidak valid."
            );
        }

        $id = filter_var(
            $value,
            FILTER_VALIDATE_INT,
            [
                'options' => [
                    'min_range' => 1,
                ],
            ]
        );

        if ($id === false) {
            throw new RuntimeException(
                "ID {$field} tidak valid."
            );
        }

        return (int) $id;
    }

    /**
     * Validasi ID nullable.
     */
    private function normalizeNullableId(
        mixed $value,
        string $field
    ): ?int {
        if ($value === null || $value === '') {
            return null;
        }

        return $this->normalizeId($value, $field);
    }

    private function assertPositiveId(
        int $id,
        string $field
    ): void {
        if ($id <= 0) {
            throw new RuntimeException(
                "ID {$field} tidak valid."
            );
        }
    }
}
