<?php

declare(strict_types=1);

namespace Modules\Master\Controllers\API\V1;

use App\Core\ApiController;
use Modules\Core\Services\OrganizationContextService;
use Modules\Master\Models\CustomerModel;
use RuntimeException;
use Throwable;

class HomesController extends ApiController
{
    private CustomerModel $customerModel;

    public function initController($request, $response, $logger)
    {
        parent::initController($request, $response, $logger);
        $this->customerModel = new CustomerModel();
    }

    private function currentOrganizationId(): int
    {
        $userId = (int) (service('authResolver')->getAuthenticatedUser()?->id ?? 0);
        if ($userId < 1) {
            throw new RuntimeException('User tidak terautentikasi.');
        }
        $context = (new OrganizationContextService())->getCurrentContext($userId);
        $organizationId = (int) ($context['organization']['id'] ?? 0);
        $unitId = (int) ($context['unit']['id'] ?? 0);
        if ($organizationId < 1 || $unitId < 1) {
            throw new RuntimeException('Konteks organisasi dan unit aktif wajib dipilih.');
        }
        return $organizationId;
    }

    public function index()
    {
        try {
            $organizationId = $this->currentOrganizationId();
            $builder = $this->customerModel
                ->groupStart()
                    ->where('organization_id', null)
                    ->orWhere('organization_id', $organizationId)
                ->groupEnd();

            $search = trim((string) $this->request->getGet('search'));

            if ($search !== '') {
                $builder->groupStart()
                    ->like('code', $search)
                    ->orLike('name', $search)
                    ->orLike('phone', $search)
                    ->orLike('email', $search)
                    ->groupEnd();
            }

            if ($this->request->getGet('customer_type')) {
                $builder->where(
                    'customer_type',
                    $this->request->getGet('customer_type')
                );
            }

            if ($this->request->getGet('is_active') !== null) {
                $builder->where(
                    'is_active',
                    (int) $this->request->getGet('is_active')
                );
            }

            $data = $builder
                ->orderBy('name', 'ASC')
                ->findAll();

            return $this->apiOk($data, 'Data pelanggan berhasil diambil.');
        } catch (Throwable $e) {
            log_message('error', '[CustomerApiController::index] ' . $e->getMessage());
            return $this->apiFail('Gagal mengambil data pelanggan.', 500);
        }
    }

    public function show($id = null)
    {
        try {
            $id = (int) $id;

            if ($id <= 0) {
                return $this->apiFail('ID pelanggan tidak valid.', 400);
            }

            $organizationId = $this->currentOrganizationId();
            $customer = $this->customerModel
                ->groupStart()
                    ->where('organization_id', null)
                    ->orWhere('organization_id', $organizationId)
                ->groupEnd()
                ->find($id);

            if (!$customer) {
                return $this->apiFail('Pelanggan tidak ditemukan.', 404);
            }

            return $this->apiOk($customer, 'Detail pelanggan berhasil diambil.');
        } catch (Throwable $e) {
            log_message('error', '[CustomerApiController::show] ' . $e->getMessage());
            return $this->apiFail('Gagal mengambil detail pelanggan.', 500);
        }
    }

    public function create()
    {
        try {
            $data = $this->request->getJSON(true);

            if (!is_array($data)) {
                return $this->apiFail('Format request tidak valid.', 400);
            }

            if (!$this->validateData($data, [
                'code' => 'required|min_length[1]|max_length[50]',
                'name' => 'required|min_length[2]|max_length[150]',
                'customer_type' => 'required|min_length[1]|max_length[50]',
                'phone' => 'permit_empty|max_length[30]',
                'email' => 'permit_empty|valid_email|max_length[150]',
                'address' => 'permit_empty|max_length[1000]',
                'is_active' => 'permit_empty|in_list[0,1]',
            ])) {
                return $this->apiFail(
                    'Validasi pelanggan gagal.',
                    422,
                    $this->validator->getErrors()
                );
            }

            $code = trim($data['code']);

            $organizationId = $this->currentOrganizationId();
            if ($this->customerModel
                ->groupStart()
                    ->where('organization_id', null)
                    ->orWhere('organization_id', $organizationId)
                ->groupEnd()
                ->where('code', $code)
                ->first()) {
                return $this->apiFail('Kode pelanggan sudah digunakan.', 409);
            }

            $userId = (int) auth()->id();

            $id = $this->customerModel->insert([
                'organization_id' => $organizationId,
                'code' => $code,
                'name' => trim($data['name']),
                'customer_type' => trim($data['customer_type']),
                'phone' => $data['phone'] ?? null,
                'email' => $data['email'] ?? null,
                'address' => $data['address'] ?? null,
                'is_active' => isset($data['is_active'])
                    ? (int) $data['is_active']
                    : 1,
                'created_by' => $userId,
                'updated_by' => $userId,
            ]);

            if (!$id) {
                return $this->apiFail(
                    'Gagal menyimpan pelanggan.',
                    500,
                    $this->customerModel->errors()
                );
            }

            return $this->apiOk(
                $this->customerModel->where('organization_id', $organizationId)->find($id),
                'Pelanggan berhasil ditambahkan.',
                201
            );
        } catch (Throwable $e) {
            log_message('error', '[CustomerApiController::create] ' . $e->getMessage());
            return $this->apiFail('Terjadi kesalahan saat menambahkan pelanggan.', 500);
        }
    }

    public function update($id = null)
    {
        try {
            $id = (int) $id;

            if ($id <= 0) {
                return $this->apiFail('ID pelanggan tidak valid.', 400);
            }

            $organizationId = $this->currentOrganizationId();
            if (!$this->customerModel->where('organization_id', $organizationId)->find($id)) {
                return $this->apiFail('Pelanggan tidak ditemukan.', 404);
            }

            $data = $this->request->getJSON(true);

            if (!is_array($data) || !$data) {
                return $this->apiFail('Data perubahan wajib diisi.', 400);
            }

            if (!$this->validateData($data, [
                'code' => 'permit_empty|min_length[1]|max_length[50]',
                'name' => 'permit_empty|min_length[2]|max_length[150]',
                'customer_type' => 'permit_empty|min_length[1]|max_length[50]',
                'phone' => 'permit_empty|max_length[30]',
                'email' => 'permit_empty|valid_email|max_length[150]',
                'address' => 'permit_empty|max_length[1000]',
                'is_active' => 'permit_empty|in_list[0,1]',
            ])) {
                return $this->apiFail(
                    'Validasi perubahan pelanggan gagal.',
                    422,
                    $this->validator->getErrors()
                );
            }

            $update = [];

            foreach (
                [
                    'code',
                    'name',
                    'customer_type',
                    'phone',
                    'email',
                    'address',
                    'is_active',
                ] as $field
            ) {
                if (array_key_exists($field, $data)) {
                    $update[$field] = $data[$field];
                }
            }

            if (isset($update['code'])) {
                $update['code'] = trim((string) $update['code']);

                $duplicate = $this->customerModel
                    ->groupStart()
                        ->where('organization_id', null)
                        ->orWhere('organization_id', $organizationId)
                    ->groupEnd()
                    ->where('code', $update['code'])
                    ->where('id !=', $id)
                    ->first();

                if ($duplicate) {
                    return $this->apiFail('Kode pelanggan sudah digunakan.', 409);
                }
            }

            foreach (['name', 'customer_type'] as $field) {
                if (isset($update[$field])) {
                    $update[$field] = trim((string) $update[$field]);
                }
            }

            if (!$update) {
                return $this->apiFail('Tidak ada data yang diperbarui.', 400);
            }

            $update['updated_by'] = (int) auth()->id();

            if (!$this->customerModel->update($id, $update)) {
                return $this->apiFail(
                    'Gagal memperbarui pelanggan.',
                    500,
                    $this->customerModel->errors()
                );
            }

            return $this->apiOk(
                $this->customerModel
                    ->where('organization_id', $organizationId)
                    ->find($id),
                'Pelanggan berhasil diperbarui.'
            );
        } catch (Throwable $e) {
            log_message('error', '[CustomerApiController::update] ' . $e->getMessage());
            return $this->apiFail('Terjadi kesalahan saat memperbarui pelanggan.', 500);
        }
    }

    public function delete($id = null)
    {
        try {
            $id = (int) $id;

            if ($id <= 0) {
                return $this->apiFail('ID pelanggan tidak valid.', 400);
            }

            $organizationId = $this->currentOrganizationId();
            if (!$this->customerModel->where('organization_id', $organizationId)->find($id)) {
                return $this->apiFail('Pelanggan tidak ditemukan.', 404);
            }

            if (!$this->customerModel->delete($id)) {
                return $this->apiFail('Gagal menghapus pelanggan.', 500);
            }

            return $this->apiOk(['id' => $id], 'Pelanggan berhasil dihapus.');
        } catch (Throwable $e) {
            log_message('error', '[CustomerApiController::delete] ' . $e->getMessage());
            return $this->apiFail('Terjadi kesalahan saat menghapus pelanggan.', 500);
        }
    }
}
