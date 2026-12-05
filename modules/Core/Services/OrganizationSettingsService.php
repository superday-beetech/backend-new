<?php

declare(strict_types=1);

namespace Modules\Core\Services;

use App\Repositories\StorageFileRepository;
use CodeIgniter\HTTP\Files\UploadedFile;
use InvalidArgumentException;
use Modules\Core\Models\OrganizationSettingModel;
use RuntimeException;
use Config\Database;
use Throwable;

final class OrganizationSettingsService
{
    private OrganizationSettingModel $model;

    private const ALLOWED_SCOPES = [
        'organization',
        'unit',
    ];

    private const ALLOWED_METADATA = [
        'input_type',
        'options',
        'is_type',
        'show_editor',
        'label',
        'class',
        'help_text',
        'validation',
        'sort_order',
        'type',
    ];

    private const ALLOWED_INPUT_TYPES = [
        'input',
        'textarea',
        'radio',
        'checkbox',
        'dropdown',
        'timezones',
        'file',
    ];

    public function __construct(
        ?OrganizationSettingModel $model = null
    ) {
        $this->model = $model ?? new OrganizationSettingModel();
    }

    /**
     * Mengambil konteks tenant dari server.
     * Tidak menerima organization_id atau unit_id dari frontend.
     */
    private function context(): array
    {
        $userId = (int) auth()->id();

        if ($userId <= 0) {
            throw new InvalidArgumentException(
                'User belum terautentikasi.'
            );
        }

        $context = service('organizationContext')
            ->getCurrentContext($userId);

        if (!is_array($context)) {
            throw new InvalidArgumentException(
                'Konteks organisasi tidak valid.'
            );
        }

        $organizationId = (int) ($context['organization']['id'] ?? 0);

        if ($organizationId <= 0) {
            throw new InvalidArgumentException(
                'Organisasi aktif belum dipilih.'
            );
        }

        $unit = $context['unit'] ?? null;

        if ($unit !== null) {
            if (!is_array($unit)) {
                throw new InvalidArgumentException(
                    'Konteks unit tidak valid.'
                );
            }

            $unitId = (int) ($unit['id'] ?? 0);

            if ($unitId <= 0) {
                throw new InvalidArgumentException(
                    'ID unit aktif tidak valid.'
                );
            }

            // Jika organization_id tersedia di konteks unit,
            // pastikan unit tersebut milik organisasi aktif.
            if (
                isset($unit['organization_id'])
                && (int) $unit['organization_id'] !== $organizationId
            ) {
                throw new InvalidArgumentException(
                    'Unit tidak sesuai dengan organisasi aktif.'
                );
            }
        }

        return [
            'user_id' => $userId,
            'organization' => $context['organization'],
            'unit' => $unit,
        ];
    }

    private function resolveScope(
        string $scope,
        array $context
    ): array {
        if (!in_array($scope, self::ALLOWED_SCOPES, true)) {
            throw new InvalidArgumentException(
                'Scope setting tidak valid.'
            );
        }

        $organizationId = (int) $context['organization']['id'];

        if ($scope === 'organization') {
            return [$organizationId, null];
        }

        $unitId = (int) ($context['unit']['id'] ?? 0);

        if ($unitId <= 0) {
            throw new InvalidArgumentException(
                'Tidak ada unit aktif untuk override pengaturan.'
            );
        }

        return [$organizationId, $unitId];
    }

    public function getAll(?string $type = null): array
    {
        $context = $this->context();

        $type = $this->normalizeType($type);

        $organizationId = (int) $context['organization']['id'];
        $unitId = isset($context['unit']['id'])
            ? (int) $context['unit']['id']
            : null;

        $settings = $this->model->getResolvedSettings(
            $organizationId,
            $unitId,
            $type
        );

        // Keep the stored value as a Storage file ID; expose preview metadata separately.
        foreach ($settings as &$setting) {
            if (($setting['input_type'] ?? null) !== 'file') {
                continue;
            }

            $fileId = filter_var(
                $setting['value'] ?? null,
                FILTER_VALIDATE_INT,
                ['options' => ['min_range' => 1]]
            );

            if ($fileId === false) {
                continue;
            }

            $file = $this->resolveSettingFile(
                $setting,
                $organizationId,
                (int) $fileId
            );

            if ($file !== null) {
                $setting['file'] = [
                    'id' => (int) $file['id'],
                    'original_name' => $file['original_name'],
                    'mime_type' => $file['mime_type'],
                    'size' => (int) $file['size'],
                    'preview_url' => '/api/v1/core/organization-settings/preview/'
                        . (int) $file['id'] . '/preview',
                ];
            }
        }
        unset($setting);

        return [
            'organization' => $context['organization'],
            'unit' => $context['unit'],
            'settings' => $settings,
        ];
    }

    /**
     * Resolve a file currently attached to an active organization setting.
     *
     * @return array<string, mixed>
     */
    public function getFileForPreview(int $fileId): array
    {
        if ($fileId < 1) {
            throw new InvalidArgumentException('File tidak ditemukan.');
        }

        $context = $this->context();
        $organizationId = (int) $context['organization']['id'];
        $unitId = isset($context['unit']['id'])
            ? (int) $context['unit']['id']
            : null;

        $settings = $this->model->getResolvedSettings(
            $organizationId,
            $unitId,
            null
        );

        foreach ($settings as $setting) {
            if (
                ($setting['input_type'] ?? null) !== 'file'
                || (int) ($setting['value'] ?? 0) !== $fileId
            ) {
                continue;
            }

            $file = $this->resolveSettingFile(
                $setting,
                $organizationId,
                $fileId
            );

            if ($file !== null) {
                return $file;
            }
        }

        throw new InvalidArgumentException('File tidak ditemukan.');
    }

    /**
     * Validate tenant ownership and the exact OrganizationSetting relation.
     */
    private function resolveSettingFile(
        array $setting,
        int $organizationId,
        int $fileId
    ): ?array {
        $file = (new StorageFileRepository())->findActiveById($fileId);

        if (
            $file === null
            || (int) ($file['organization_id'] ?? 0) !== $organizationId
            || (int) ($setting['organization_id'] ?? 0) !== $organizationId
        ) {
            return null;
        }

        $settingId = (int) ($setting['id'] ?? 0);

        if ($settingId < 1) {
            return null;
        }

        $relations = service('storage')->getRelations($fileId);

        foreach ($relations as $relation) {
            if (
                ($relation['module'] ?? null) === 'Core'
                && ($relation['entity_type'] ?? null) === 'OrganizationSetting'
                && (string) ($relation['entity_id'] ?? '') === (string) $settingId
                && ($relation['purpose'] ?? null) === 'organization_setting'
            ) {
                return $file;
            }
        }

        return null;
    }

    public function save(
        string $name,
        mixed $value,
        string $scope = 'organization',
        array $metadata = []
    ): int {
        $name = trim($name);
        $this->validateName($name);

        $context = $this->context();

        [$organizationId, $unitId] = $this->resolveScope(
            $scope,
            $context
        );

        $metadata = $this->validateMetadata($metadata);

        return $this->model->saveScoped(
            $name,
            $value,
            $organizationId,
            $unitId,
            (int) $context['user_id'],
            $metadata
        );
    }

    public function delete(
        string $name,
        string $scope = 'organization'
    ): bool {
        $name = trim($name);
        $this->validateName($name);

        $context = $this->context();

        [$organizationId, $unitId] = $this->resolveScope(
            $scope,
            $context
        );

        return $this->model->deleteScoped(
            $name,
            $organizationId,
            $unitId
        );
    }

    private function validateName(string $name): void
    {
        if (
            $name === ''
            || strlen($name) > 128
            || preg_match('/^[a-zA-Z0-9_.-]+$/', $name) !== 1
        ) {
            throw new InvalidArgumentException(
                'Nama setting tidak valid.'
            );
        }
    }

    private function normalizeType(?string $type): ?string
    {
        if ($type === null) {
            return null;
        }

        $type = trim($type);

        if ($type === '') {
            return null;
        }

        if (strlen($type) > 255) {
            throw new InvalidArgumentException(
                'Tipe setting terlalu panjang.'
            );
        }

        return $type;
    }

    private function validateMetadata(array $metadata): array
    {
        $unknown = array_diff(
            array_keys($metadata),
            self::ALLOWED_METADATA
        );

        if ($unknown !== []) {
            throw new InvalidArgumentException(
                'Metadata setting mengandung field yang tidak diizinkan: '
                . implode(', ', $unknown)
            );
        }

        if (
            isset($metadata['input_type'])
            && !in_array(
                $metadata['input_type'],
                self::ALLOWED_INPUT_TYPES,
                true
            )
        ) {
            throw new InvalidArgumentException(
                'Input type setting tidak valid.'
            );
        }

        if (
            isset($metadata['show_editor'])
            && !in_array($metadata['show_editor'], ['0', '1'], true)
        ) {
            throw new InvalidArgumentException(
                'Nilai show_editor tidak valid.'
            );
        }

        if (
            isset($metadata['label'])
            && (
                !is_string($metadata['label'])
                || strlen($metadata['label']) > 128
            )
        ) {
            throw new InvalidArgumentException(
                'Label setting tidak valid.'
            );
        }

        if (
            isset($metadata['class'])
            && (
                !is_string($metadata['class'])
                || strlen($metadata['class']) > 255
            )
        ) {
            throw new InvalidArgumentException(
                'Class setting tidak valid.'
            );
        }

        if (
            isset($metadata['validation'])
            && (
                !is_string($metadata['validation'])
                || strlen($metadata['validation']) > 128
            )
        ) {
            throw new InvalidArgumentException(
                'Validation setting tidak valid.'
            );
        }

        if (
            isset($metadata['type'])
            && (
                !is_string($metadata['type'])
                || trim($metadata['type']) === ''
                || strlen($metadata['type']) > 255
            )
        ) {
            throw new InvalidArgumentException(
                'Kategori setting tidak valid.'
            );
        }

        if (isset($metadata['sort_order'])) {
            $sortOrder = filter_var(
                $metadata['sort_order'],
                FILTER_VALIDATE_INT
            );

            if ($sortOrder === false || $sortOrder < 0 || $sortOrder > 255) {
                throw new InvalidArgumentException(
                    'Sort order setting tidak valid.'
                );
            }

            $metadata['sort_order'] = $sortOrder;
        }

        foreach (['options', 'is_type', 'help_text'] as $field) {
            if (
                array_key_exists($field, $metadata)
                && $metadata[$field] !== null
                && !is_string($metadata[$field])
            ) {
                throw new InvalidArgumentException(
                    "Metadata {$field} harus berupa string atau null."
                );
            }
        }

        if (
            isset($metadata['is_type'])
            && strlen($metadata['is_type']) > 31
        ) {
            throw new InvalidArgumentException(
                'is_type terlalu panjang.'
            );
        }

        return $metadata;
    }

    /**
     * Upload file untuk pengaturan organisasi atau unit.
     *
     * File disimpan melalui Storage System sebagai private.
     * tbl_settings.value menyimpan ID file, bukan nama/path file.
     *
     * @return array<string, mixed>
     */
    public function uploadFile(
        string $name,
        UploadedFile $file,
        string $scope = 'organization'
    ): array {
        $this->validateName($name);

        if (! $file->isValid() || $file->hasMoved()) {
            throw new InvalidArgumentException(
                'File upload tidak valid atau sudah dipindahkan.'
            );
        }

        $context = $this->context();

        [$organizationId, $unitId] = $this->resolveScope(
            $scope,
            $context
        );

        // Upload hanya boleh untuk setting file yang sudah terdaftar.
        $setting = $this->model->findByScope(
            $name,
            $organizationId,
            $scope === 'unit' ? $unitId : null
        );

        if ($setting === null && $scope === 'unit') {
            $setting = $this->model->findByScope(
                $name,
                $organizationId,
                null
            );
        }

        if ($setting === null) {
            throw new InvalidArgumentException(
                'Definisi pengaturan tidak ditemukan pada scope organisasi/unit.'
            );
        }

        if (($setting['input_type'] ?? null) !== 'file') {
            throw new InvalidArgumentException(
                'Pengaturan ini tidak menerima upload file.'
            );
        }
        /* $setting = $this->model->findByScope(
            $name,
            $organizationId,
            $unitId
        );

        if ($setting === null) {
            throw new InvalidArgumentException(
                'Pengaturan file tidak ditemukan pada scope yang dipilih.'
            );
        }

        if (($setting['input_type'] ?? null) !== 'file') {
            throw new InvalidArgumentException(
                'Pengaturan ini tidak menerima upload file.'
            );
        } */

        $sourcePath = $file->getTempName();

        if (! is_file($sourcePath) || ! is_readable($sourcePath)) {
            throw new RuntimeException(
                'File sementara tidak ditemukan atau tidak dapat dibaca.'
            );
        }

        $db = Database::connect();
        $db->transBegin();

        try {
            // Gunakan Storage System yang sudah tersedia.
            $stored = service('fileHandler')->upload(
                sourcePath: $sourcePath,
                originalName: $file->getClientName(),
                uploadedBy: (int) $context['user_id'],
                organizationId: $organizationId,
                visibility: 'private'
            );

            $fileId = (int) ($stored['id'] ?? 0);

            if ($fileId < 1) {
                throw new RuntimeException(
                    'Storage tidak mengembalikan ID file yang valid.'
                );
            }

            // Hubungkan file dengan entitas Organization Setting.
            service('storage')->attach(
                fileId: $fileId,
                module: 'Core',
                entityType: 'OrganizationSetting',
                entityId: (string) $setting['id'],
                purpose: 'organization_setting',
                createdBy: (int) $context['user_id']
            );

            // Simpan ID file sebagai value pengaturan.
            $saved = $this->model->saveScoped(
                $name,
                (string) $fileId,
                $organizationId,
                $unitId,
                (int) $context['user_id']
            );

            if (! $saved) {
                throw new RuntimeException(
                    'Gagal menyimpan referensi file ke pengaturan.'
                );
            }

            if ($db->transStatus() === false) {
                throw new RuntimeException(
                    'Transaksi penyimpanan file gagal.'
                );
            }

            $db->transCommit();

            return [
                'name' => $name,
                'file_id' => $fileId,
                'organization_id' => $organizationId,
                'unit_id' => $unitId,
                'original_name' => $stored['original_name'] ?? $file->getClientName(),
                'mime_type' => $stored['mime_type'] ?? null,
                'size' => $stored['size'] ?? null,
                'visibility' => 'private',
            ];
        } catch (Throwable $exception) {
            $db->transRollback();

            throw $exception;
        }
    }

}
