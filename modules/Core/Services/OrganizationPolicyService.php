<?php

declare(strict_types=1);

namespace Modules\Core\Services;

use Config\Database;
use CodeIgniter\Database\BaseConnection;
use RuntimeException;
use Throwable;

/**
 * Kebijakan operasional per organisasi.
 *
 * Disimpan pada core_organizations.settings agar tidak mencampur
 * pengaturan bisnis organisasi dengan tbl_settings global aplikasi.
 */
final class OrganizationPolicyService
{
    private const DEFAULTS = [
        'procurement' => [
            'allow_partial_receipts' => true,
            'allow_over_receipt' => false,
        ],
        'inventory' => [
            'require_expiry_date' => true,
            'allow_repeated_batch_number' => false,
        ],
    ];

    private BaseConnection $db;
    private OrganizationService $organizations;

    public function __construct(
        ?BaseConnection $db = null,
        ?OrganizationService $organizations = null
    ) {
        $this->db = $db ?? Database::connect();
        $this->organizations = $organizations ?? new OrganizationService();
    }

    public function resolve(int $organizationId): array
    {
        if ($organizationId <= 0) {
            throw new RuntimeException('Organisasi untuk kebijakan tidak valid.');
        }

        $row = $this->db->table('core_organizations')
            ->select('settings')
            ->where('id', $organizationId)
            ->where('status', 'active')
            ->where('deleted_at', null)
            ->get()
            ->getRowArray();

        if ($row === null) {
            throw new RuntimeException('Organisasi untuk kebijakan tidak ditemukan.');
        }

        $settings = $this->decodeSettings($row['settings'] ?? null);
        $stored = $settings['policies'] ?? [];

        if (! is_array($stored)) {
            throw new RuntimeException('Format kebijakan organisasi tidak valid.');
        }

        $policies = array_replace_recursive(self::DEFAULTS, $stored);

        $this->validateCompletePolicies($policies);

        return $policies;
    }

    /**
     * Update parsial. Hanya owner/admin organisasi yang boleh mengubah.
     *
     * Payload hanya menerima kelompok procurement dan inventory.
     */
    public function update(
        int $userId,
        int $organizationId,
        array $patch
    ): array {
        if (! $this->organizations->userCanManage($userId, $organizationId)) {
            throw new RuntimeException(
                'Hanya owner atau admin yang dapat mengubah kebijakan organisasi.'
            );
        }

        $normalizedPatch = $this->normalizePatch($patch);

        if ($normalizedPatch === []) {
            throw new RuntimeException('Tidak ada kebijakan yang diperbarui.');
        }

        $this->db->transBegin();

        try {
            $row = $this->db->query(
                'SELECT settings
                 FROM core_organizations
                 WHERE id = ? AND status = ? AND deleted_at IS NULL
                 FOR UPDATE',
                [$organizationId, 'active']
            )->getRowArray();

            if ($row === null) {
                throw new RuntimeException('Organisasi tidak ditemukan atau tidak aktif.');
            }

            $settings = $this->decodeSettings($row['settings'] ?? null);
            $current = $settings['policies'] ?? [];

            if (! is_array($current)) {
                throw new RuntimeException('Format kebijakan organisasi tersimpan tidak valid.');
            }

            $merged = array_replace_recursive(
                self::DEFAULTS,
                $current,
                $normalizedPatch
            );

            $this->validateCompletePolicies($merged);

            $settings['policies'] = $merged;
            $encoded = json_encode(
                $settings,
                JSON_THROW_ON_ERROR | JSON_UNESCAPED_UNICODE
            );

            $updated = $this->db->table('core_organizations')
                ->where('id', $organizationId)
                ->update(['settings' => $encoded]);

            if ($updated === false || $this->db->transStatus() === false) {
                throw new RuntimeException('Gagal menyimpan kebijakan organisasi.');
            }

            if (! $this->db->transCommit()) {
                throw new RuntimeException('Gagal melakukan commit kebijakan organisasi.');
            }

            return $merged;
        } catch (Throwable $e) {
            $this->db->transRollback();
            throw $e;
        }
    }

    private function normalizePatch(array $patch): array
    {
        $allowedGroups = ['procurement', 'inventory'];

        foreach ($patch as $group => $values) {
            if (! in_array($group, $allowedGroups, true) || ! is_array($values)) {
                throw new RuntimeException('Kelompok kebijakan tidak dikenal atau formatnya salah.');
            }
        }

        $normalized = [];

        $booleanKeys = [
            'procurement' => [
                'allow_partial_receipts',
                'allow_over_receipt',
            ],
            'inventory' => [
                'require_expiry_date',
                'allow_repeated_batch_number',
            ],
        ];

        foreach ($patch as $group => $values) {
            foreach ($values as $key => $value) {
                if (! in_array($key, $booleanKeys[$group], true)) {
                    throw new RuntimeException("Kebijakan {$group}.{$key} tidak didukung.");
                }

                if (! is_bool($value)) {
                    throw new RuntimeException("Kebijakan {$group}.{$key} harus bernilai boolean.");
                }

                $normalized[$group][$key] = $value;
            }
        }

        return $normalized;
    }

    private function validateCompletePolicies(array $policies): void
    {
        foreach (self::DEFAULTS as $group => $defaults) {
            if (! isset($policies[$group]) || ! is_array($policies[$group])) {
                throw new RuntimeException("Kelompok kebijakan {$group} tidak valid.");
            }

            foreach ($defaults as $key => $default) {
                if (
                    ! array_key_exists($key, $policies[$group])
                    || ! is_bool($policies[$group][$key])
                ) {
                    throw new RuntimeException("Nilai kebijakan {$group}.{$key} tidak valid.");
                }
            }
        }
    }

    private function decodeSettings(mixed $raw): array
    {
        if ($raw === null || $raw === '') {
            return [];
        }

        if (is_array($raw)) {
            return $raw;
        }

        if (! is_string($raw)) {
            throw new RuntimeException('Format settings organisasi tidak valid.');
        }

        $decoded = json_decode($raw, true);

        if (json_last_error() !== JSON_ERROR_NONE || ! is_array($decoded)) {
            throw new RuntimeException('JSON settings organisasi tidak valid.');
        }

        return $decoded;
    }
}
