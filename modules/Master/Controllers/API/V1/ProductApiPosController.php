<?php

declare(strict_types=1);

namespace Modules\Master\Controllers\API\V1;

use App\Core\ApiController;
use Config\Database;
use DateTimeImmutable;
use Modules\Core\Services\OrganizationContextService;
use Modules\Sales\Config\SalesPolicy;
use RuntimeException;
use Throwable;

class ProductApiPosController extends ApiController
{
    private $db;

    public function initController($request, $response, $logger)
    {
        parent::initController($request, $response, $logger);

        $this->db = Database::connect('apps');
    }

    private function currentTenant(): array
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
        return [
            'organization_id' => $organizationId,
            'organization_unit_id' => $unitId,
        ];
    }

    public function index()
    {
        try {
            $page = max(
                1,
                (int) ($this->request->getGet('page') ?? 1)
            );

            $perPage = (int) ($this->request->getGet('per_page') ?? 20);
            $perPage = max(1, min($perPage, 100));

            $search = trim(
                (string) ($this->request->getGet('search') ?? '')
            );

            $tenant = $this->currentTenant();
            $policy = config(SalesPolicy::class);
            $organizationId = (int) $tenant['organization_id'];
            $unitId = (int) $tenant['organization_unit_id'];

            $stockTenantFilter = $policy->allowUnassignedStock
                ? 'AND organization_id = ' . $organizationId
                    . ' AND (organization_unit_id = ' . $unitId
                    . ' OR organization_unit_id IS NULL)'
                : 'AND organization_id = ' . $organizationId
                    . ' AND organization_unit_id = ' . $unitId;

            $saleDate = date('Y-m-d');

            // Validasi tanggal transaksi.
            $parsedDate = DateTimeImmutable::createFromFormat(
                '!Y-m-d',
                $saleDate
            );

            if (
                $parsedDate === false
                || $parsedDate->format('Y-m-d') !== $saleDate
            ) {
                return $this->apiFail(
                    'Tanggal transaksi tidak valid.',
                    400
                );
            }

            if (mb_strlen($search) > 100) {
                return $this->apiFail(
                    'Kata pencarian terlalu panjang.',
                    400
                );
            }

            /*
             * Subquery stok layak jual.
             *
             * Mengikuti aturan allocateStock():
             * - Batch aktif.
             * - Stok tersisa lebih dari nol.
             * - Belum kedaluwarsa pada tanggal transaksi.
             */
            $stockSubquery = '
                (
                    SELECT
                        product_id,
                        SUM(quantity_remaining) AS stock_available
                    FROM product_batches
                    WHERE status = ' . $this->db->escape('available') . '
                      ' . $stockTenantFilter . '
                      AND quantity_remaining > 0
                      AND (
                          expired_at IS NULL
                          OR expired_at >= ' . $this->db->escape($saleDate) . '
                      )
                    GROUP BY product_id
                ) stock
            ';

            /*
             * Builder yang sama digunakan untuk menghitung
             * total data dan mengambil hasil pencarian.
             */
            $buildQuery = function () use (
                $stockSubquery,
                $search
            ) {
                $builder = $this->db->table('products');

                $builder->join(
                    $stockSubquery,
                    'stock.product_id = products.id',
                    'left',
                    false
                );

                $builder->join(
                    'categories',
                    'categories.id = products.category_id',
                    'left'
                );

                $builder->join(
                    'units',
                    'units.id = products.unit_id',
                    'left'
                );



                $builder->where('products.is_active', 1);

                if ($search !== '') {
                    $builder->groupStart()
                        ->like('products.name', $search)
                        ->orLike('products.sku', $search)
                        ->orLike('products.barcode', $search)
                        ->groupEnd();
                }

                return $builder;
            };

            // Hitung total produk yang memenuhi ketentuan POS.
            $total = $buildQuery()->countAllResults();
            // print_r($total);
            // exit;
            // Ambil data produk.
            $builder = $buildQuery();

            $builder->select([
                'products.id',
                'products.sku',
                'products.barcode',
                'products.name',
                'products.category_id',
                'products.unit_id',
                'products.is_active',
                'products.selling_price',
                'categories.name AS category_name',
                'units.name AS unit_name',
                'units.abbreviation AS unit_abbreviation',
                'COALESCE(stock.stock_available, 0) AS stock_available',
            ]);

            $items = $builder
                ->orderBy('products.name', 'ASC')
                ->limit($perPage, ($page - 1) * $perPage)
                ->get()
                ->getResultArray();

            return $this->apiOk([
                'items' => $items,
                'pagination' => [
                    'current_page' => $page,
                    'per_page' => $perPage,
                    'total' => $total,
                    'total_pages' => (int) ceil($total / $perPage),
                ],
                'sale_date' => $saleDate,
            ], 'Produk POS berhasil diambil.');
        } catch (Throwable $e) {
            log_message(
                'error',
                '[ProductApiPosController::index] ' . $e->getMessage()
            );

            return $this->apiFail(
                'Gagal mengambil produk POS.',
                500
            );
        }
    }

    // FileController::productImage()
    public function productImage($filename = null)
    {
        $filename = basename((string) $filename);
        $path = WRITEPATH . 'uploads/products/' . $filename;

        if (!$filename || !is_file($path)) {
            return $this->response->setStatusCode(404);
        }

        return $this->response
            ->setHeader('Content-Type', mime_content_type($path))
            ->setHeader('Cache-Control', 'public, max-age=86400')
            ->setBody(file_get_contents($path));
    }
}
