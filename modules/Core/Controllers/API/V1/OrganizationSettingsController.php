<?php

declare(strict_types=1);

namespace Modules\Core\Controllers\API\V1;

use App\Core\ApiController;
use CodeIgniter\HTTP\ResponseInterface;
use InvalidArgumentException;
use Modules\Core\Services\OrganizationSettingsService;
use Throwable;

final class OrganizationSettingsController extends ApiController
{
    private OrganizationSettingsService $settingsService;

    private const SAVE_FIELDS = [
        'name',
        'value',
        'scope',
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

    private const DELETE_FIELDS = [
        'name',
        'scope',
    ];

    public function __construct()
    {
        $this->settingsService = new OrganizationSettingsService();
    }

    /**
     * GET /api/v1/core/organization-settings
     */
    public function index(): ResponseInterface
    {
        try {
            $type = $this->request->getGet('type');

            if ($type !== null && !is_string($type)) {
                throw new InvalidArgumentException(
                    'Parameter type tidak valid.'
                );
            }

            return $this->apiOk(
                $this->settingsService->getAll($type),
                'Pengaturan organisasi berhasil dimuat.'
            );
        } catch (Throwable $e) {
            return $this->handleException(
                $e,
                'Gagal memuat pengaturan organisasi.'
            );
        }
    }

    /**
     * PUT /api/v1/core/organization-settings/save
     */
    public function save(): ResponseInterface
    {
        try {
            $data = $this->getRequestData();

            if (!is_array($data)) {
                throw new InvalidArgumentException(
                    'Payload pengaturan tidak valid.'
                );
            }

            $this->rejectUnknownFields(
                $data,
                self::SAVE_FIELDS
            );

            if (
                !isset($data['name'])
                || !is_string($data['name'])
            ) {
                throw new InvalidArgumentException(
                    'Nama setting wajib berupa string.'
                );
            }

            if (!array_key_exists('value', $data)) {
                throw new InvalidArgumentException(
                    'Nilai setting wajib diisi.'
                );
            }

            $scope = $data['scope'] ?? 'organization';

            if (!is_string($scope)) {
                throw new InvalidArgumentException(
                    'Scope setting tidak valid.'
                );
            }

            $metadata = array_intersect_key(
                $data,
                array_flip([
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
                ])
            );

            $id = $this->settingsService->save(
                $data['name'],
                $data['value'],
                $scope,
                $metadata
            );

            return $this->apiOk(
                ['id' => $id],
                'Pengaturan berhasil disimpan.'
            );
        } catch (Throwable $e) {
            return $this->handleException(
                $e,
                'Gagal menyimpan pengaturan.'
            );
        }
    }

    /**
     * DELETE /api/v1/core/organization-settings/delete-setting
     */
    public function deleteSetting(): ResponseInterface
    {
        try {
            $data = $this->getRequestData();

            if (!is_array($data)) {
                throw new InvalidArgumentException(
                    'Payload penghapusan tidak valid.'
                );
            }

            $this->rejectUnknownFields(
                $data,
                self::DELETE_FIELDS
            );

            if (
                !isset($data['name'])
                || !is_string($data['name'])
            ) {
                throw new InvalidArgumentException(
                    'Nama setting wajib diisi.'
                );
            }

            $scope = $data['scope'] ?? 'organization';

            if (!is_string($scope)) {
                throw new InvalidArgumentException(
                    'Scope setting tidak valid.'
                );
            }

            $deleted = $this->settingsService->delete(
                $data['name'],
                $scope
            );

            if (!$deleted) {
                return $this->apiFail(
                    'NOT_FOUND',
                    'Pengaturan pada scope tersebut tidak ditemukan.',
                    404
                );
            }

            return $this->apiOk(
                null,
                'Override pengaturan berhasil dihapus.'
            );
        } catch (Throwable $e) {
            return $this->handleException(
                $e,
                'Gagal menghapus pengaturan.'
            );
        }
    }

    private function rejectUnknownFields(
        array $data,
        array $allowedFields
    ): void {
        $unknown = array_diff(
            array_keys($data),
            $allowedFields
        );

        if ($unknown !== []) {
            throw new InvalidArgumentException(
                'Field payload tidak diizinkan: '
                . implode(', ', $unknown)
            );
        }
    }

    public function upload()
    {
        $file = $this->request->getFile('file');

        $settingName = trim(
            (string) $this->request->getPost('setting_name')
        );

        $scope = trim(
            (string) ($this->request->getPost('scope') ?? 'organization')
        );

        if ($settingName === '') {
            return $this->response
                ->setStatusCode(422)
                ->setJSON([
                    'status'  => false,
                    'message' => 'Nama setting wajib diisi.',
                ]);
        }

        if (! in_array($scope, ['organization', 'unit'], true)) {
            return $this->response
                ->setStatusCode(422)
                ->setJSON([
                    'status'  => false,
                    'message' => 'Scope setting tidak valid.',
                ]);
        }

        if (
            $file === null
            || ! $file->isValid()
            || $file->hasMoved()
        ) {
            return $this->response
                ->setStatusCode(422)
                ->setJSON([
                    'status'  => false,
                    'message' => 'File tidak valid atau gagal diunggah.',
                ]);
        }

        try {
            $service = new OrganizationSettingsService();

            $result = $service->uploadFile(
                $settingName,
                $file,
                $scope
            );

            return $this->response->setJSON([
                'status'  => true,
                'message' => 'File berhasil diunggah.',
                'data'    => $result,
            ]);
        } catch (\InvalidArgumentException $e) {
            return $this->response
                ->setStatusCode(422)
                ->setJSON([
                    'status'  => false,
                    'message' => $e->getMessage(),
                ]);
        } catch (\Throwable $e) {
            log_message(
                'error',
                'Organization settings upload failed: {error}',
                ['error' => $e->getMessage()]
            );

            return $this->response
                ->setStatusCode(500)
                ->setJSON([
                    'status'  => false,
                    'message' => 'Gagal mengunggah file setting.',
                ]);
        }
    }
}
