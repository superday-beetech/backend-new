<?php

declare(strict_types=1);

namespace Modules\Core\Models;

use CodeIgniter\Model;
use InvalidArgumentException;

class OrganizationSettingModel extends Model
{
    protected $table            = 'tbl_settings';
    protected $primaryKey       = 'id';
    protected $returnType       = 'array';
    protected $useAutoIncrement = true;
    protected $useTimestamps    = false;

    protected $allowedFields = [
        'name',
        'organization_id',
        'unit_id',
        'input_type',
        'options',
        'is_type',
        'show_editor',
        'label',
        'value',
        'class',
        'help_text',
        'validation',
        'sort_order',
        'created_at',
        'updated_at',
        'updated_by',
        'type',
        'deleted',
    ];

    /**
     * Mengambil setting organisasi dan override unit.
     * Unit memiliki prioritas lebih tinggi daripada organisasi.
     */

    public function getResolvedSettings(
        int $organizationId,
        ?int $unitId = null,
        ?string $type = null
    ): array {
        if ($organizationId <= 0) {
            throw new InvalidArgumentException(
                'Organization ID tidak valid.'
            );
        }

        if ($unitId !== null && $unitId <= 0) {
            throw new InvalidArgumentException(
                'Unit ID tidak valid.'
            );
        }

        $builder = $this->builder()
            ->where('deleted', 0)
            ->groupStart()
                // Global settings
                ->groupStart()
                    ->where('organization_id', null)
                    ->where('unit_id', null)
                ->groupEnd()

                // Organization and unit settings
                ->orGroupStart()
                    ->where('organization_id', $organizationId)
                    ->groupStart()
                        ->where('unit_id', null);

        if ($unitId !== null) {
            $builder->orWhere('unit_id', $unitId);
        }

        $builder
                    ->groupEnd()
                ->groupEnd()
            ->groupEnd();

        if ($type !== null && $type !== '') {
            $builder->where('type', $type);
        }

        $rows = $builder
            ->orderBy(
                'CASE
                WHEN organization_id IS NULL THEN 1
                WHEN unit_id IS NULL THEN 2
                ELSE 3
            END',
                'ASC',
                false
            )
            ->orderBy('sort_order', 'ASC')
            ->orderBy('id', 'ASC')
            ->get()
            ->getResultArray();

        $resolved = [];

        foreach ($rows as $row) {
            $resolved[(string) $row['name']] = $row;
        }

        return array_values($resolved);
    }


    /**
     * Mengambil satu setting berdasarkan scope tepat.
     */
    public function findByScope(
        string $name,
        int $organizationId,
        ?int $unitId
    ): ?array {
        $builder = $this->builder()
            ->where('name', $name)
            ->where('organization_id', $organizationId)
            ->where('deleted', 0);

        if ($unitId === null) {
            $builder->where('unit_id', null);
        } else {
            $builder->where('unit_id', $unitId);
        }

        return $builder->get()->getRowArray() ?: null;
    }

    /**
     * Insert atau update setting pada scope yang tepat.
     */
    public function saveScoped(
        string $name,
        mixed $value,
        int $organizationId,
        ?int $unitId,
        int $updatedBy,
        array $metadata = []
    ): int {
        if ($organizationId <= 0 || $updatedBy <= 0) {
            throw new InvalidArgumentException('Identitas organisasi atau user tidak valid.');
        }

        if (!is_scalar($value) && $value !== null && !is_array($value)) {
            throw new InvalidArgumentException('Tipe nilai setting tidak didukung.');
        }

        $serialized = is_array($value)
            ? json_encode($value, JSON_THROW_ON_ERROR | JSON_UNESCAPED_UNICODE)
            : (is_bool($value) ? ($value ? '1' : '0') : (string) ($value ?? ''));


        $existing = $this->findByScope(
            $name,
            $organizationId,
            $unitId
        );

        $now = date('Y-m-d H:i:s');

        $data = [
            'value'      => $serialized,
            'updated_at' => $now,
            'updated_by' => $updatedBy,
            'deleted'    => 0,
        ];

        if ($existing !== null) {
            if (!$this->update((int) $existing['id'], $data)) {
                throw new \RuntimeException('Gagal memperbarui pengaturan.');
            }

            return (int) $existing['id'];
        }

        // Cari definisi setting dari scope yang lebih rendah prioritasnya.
        $definition = $this->builder()
            ->where('name', $name)
            ->where('deleted', 0)
            ->groupStart()
                ->groupStart()
                    ->where('organization_id', null)
                    ->where('unit_id', null)
                ->groupEnd()
                ->orGroupStart()
                    ->where('organization_id', $organizationId)
                    ->where('unit_id', null)
                ->groupEnd()
            ->groupEnd()
            ->orderBy(
                'CASE WHEN organization_id IS NULL THEN 1 ELSE 2 END',
                'ASC',
                false
            )
            ->get()
            ->getRowArray();

        $defaults = [
            'name'            => $name,
            'organization_id' => $organizationId,
            'unit_id'         => $unitId,
            'input_type'      => $metadata['input_type'] ?? $definition['input_type'] ?? 'input',
            'options'         => $metadata['options'] ?? $definition['options'] ?? null,
            'is_type'         => $metadata['is_type'] ?? $definition['is_type'] ?? null,
            'show_editor'     => $metadata['show_editor'] ?? $definition['show_editor'] ?? '0',
            'label'           => $metadata['label'] ?? $definition['label'] ?? $name,
            'class'           => $metadata['class'] ?? $definition['class'] ?? '',
            'help_text'       => $metadata['help_text'] ?? $definition['help_text'] ?? null,
            'validation'      => $metadata['validation'] ?? $definition['validation'] ?? '',
            'sort_order'      => $metadata['sort_order'] ?? $definition['sort_order'] ?? 0,
            'created_at'      => $now,
            'type'            => $metadata['type'] ?? $definition['type'] ?? 'general',
            'deleted'         => 0,
        ];

        $id = $this->insert(array_merge($defaults, $data), true);

        if ($id === false) {
            throw new \RuntimeException('Gagal menyimpan pengaturan.');
        }

        return (int) $id;

    }

    /**
     * Hapus override pada scope tertentu.
     */
    public function deleteScoped(
        string $name,
        int $organizationId,
        ?int $unitId
    ): bool {
        $existing = $this->findByScope(
            $name,
            $organizationId,
            $unitId
        );

        if ($existing === null) {
            return false;
        }

        return (bool) $this->update((int) $existing['id'], [
            'deleted'    => 1,
            'updated_at' => date('Y-m-d H:i:s'),
        ]);
    }
}
