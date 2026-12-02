<?php

declare(strict_types=1);

namespace Modules\Sales\Controllers\API\V1;

use App\Core\ApiController;
use App\Enum\ApiErrorCode;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use InvalidArgumentException;
use Modules\Sales\Services\SalesService;
use Psr\Log\LoggerInterface;
use RuntimeException;
use Throwable;
use DomainException;

class SalesApiController extends ApiController
{
    protected SalesService $salesService;

    private const SETTLEMENT_MODES = [
        'paid',
        'partial',
        'receivable',
    ];

    private const PAYMENT_METHODS = [
        'cash',
        'transfer',
        'qris',
        'debit',
        'credit',
        'other',
    ];

    public function initController(
        RequestInterface $request,
        ResponseInterface $response,
        LoggerInterface $logger
    ) {
        parent::initController($request, $response, $logger);

        $this->salesService = new SalesService();
    }

    // =========================================================
    // GET /api/v1/sales/sales-api
    // =========================================================
    public function index()
    {
        try {
            $result = $this->salesService->getSales([
                'page'     => $this->request->getGet('page'),
                'per_page' => $this->request->getGet('per_page'),
                'search'   => $this->request->getGet('search'),
                'status'   => $this->request->getGet('status'),
            ]);

            return $this->apiOk(
                $result,
                'Data penjualan berhasil dimuat.'
            );
        } catch (Throwable $e) {
            $this->logError('index', $e);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Gagal memuat data penjualan.'
            );
        }
    }

    // =========================================================
    // GET /api/v1/sales/sales-api/{id}
    // =========================================================
    public function show($id = null)
    {
        $saleId = $this->normalizeId($id);

        if ($saleId === null) {
            return $this->apiFail(
                ApiErrorCode::INVALID_ID,
                'ID penjualan tidak valid.'
            );
        }

        try {
            $sale = $this->salesService->getSaleDetail($saleId);

            if (!$sale) {
                return $this->apiFail(
                    ApiErrorCode::NOT_FOUND,
                    'Data penjualan tidak ditemukan.'
                );
            }

            return $this->apiOk(
                $sale,
                'Detail penjualan berhasil dimuat.'
            );
        } catch (Throwable $e) {
            $this->logError('show', $e, [
                'sale_id' => $saleId,
            ]);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Gagal memuat detail penjualan.'
            );
        }
    }

    // =========================================================
    // POST /api/v1/sales/sales-api
    // =========================================================
    public function create()
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        $data = $this->getRequestData();

        if (!is_array($data)) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Format request tidak valid.'
            );
        }

        if (
            !isset($data['items'])
            || !is_array($data['items'])
            || $data['items'] === []
        ) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                'Minimal satu item diperlukan.'
            );
        }

        try {
            $saleId = $this->salesService->createDraft(
                $data,
                $userId
            );

            $sale = $this->salesService->getSaleDetail($saleId);

            if (!$sale) {
                $this->logError(
                    'create.detail',
                    new RuntimeException(
                        'Draft berhasil dibuat tetapi detail tidak ditemukan.'
                    ),
                    ['sale_id' => $saleId]
                );

                return $this->apiFail(
                    ApiErrorCode::INTERNAL_SERVER_ERROR,
                    'Draft berhasil diproses tetapi detail gagal dimuat.'
                );
            }

            return $this->apiOk(
                $sale,
                'Draft penjualan berhasil dibuat.',
                201
            );
        } catch (DomainException $e) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        } catch (InvalidArgumentException | RuntimeException $e) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        } catch (Throwable $e) {
            $this->logError('create', $e);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Terjadi kesalahan saat membuat penjualan.'
            );
        }
    }

    // =========================================================
    // POST /api/v1/sales/sales-api/checkout
    // =========================================================
    public function checkout()
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        $data = $this->getRequestData();

        if (!is_array($data)) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Format request tidak valid.'
            );
        }

        if (!is_array($data['payment'] ?? null)) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Data pembayaran tidak valid.'
            );
        }

        $idempotencyKey = $this->getIdempotencyKey();

        if ($idempotencyKey === null) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Idempotency-Key wajib dikirim.'
            );
        }

        if (strlen($idempotencyKey) > 128) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Idempotency-Key maksimal 128 karakter.'
            );
        }

        try {
            $payment = $this->paymentFromRequest(
                $data['payment']
            );

            $saleId = $this->salesService->checkout(
                $data,
                $payment,
                $userId,
                $idempotencyKey
            );

            $sale = $this->salesService->getSaleDetail($saleId);

            if (!$sale) {
                $this->logError(
                    'checkout.detail',
                    new RuntimeException(
                        'Checkout berhasil tetapi detail tidak ditemukan.'
                    ),
                    ['sale_id' => $saleId]
                );

                return $this->apiFail(
                    ApiErrorCode::INTERNAL_SERVER_ERROR,
                    'Transaksi telah diproses tetapi detail gagal dimuat. Gunakan Idempotency-Key yang sama untuk mengulangi request.'
                );
            }

            return $this->apiOk(
                $sale,
                'Penjualan berhasil diselesaikan.',
                201
            );
        } catch (DomainException $e) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        } catch (InvalidArgumentException | RuntimeException $e) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        } catch (Throwable $e) {
            $this->logError('checkout', $e);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Terjadi kesalahan saat menyelesaikan penjualan.'
            );
        }
    }

    // =========================================================
    // GET/POST generate number (existing endpoint)
    // =========================================================
    public function generateNumber()
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        try {
            $saleNumber = $this->salesService->previewSaleNumber();

            return $this->apiOk(
                ['sale_number' => $saleNumber],
                'Nomor transaksi berhasil dibuat.'
            );
        } catch (Throwable $e) {
            $this->logError('generateNumber', $e);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Gagal membuat nomor transaksi.'
            );
        }
    }

    // =========================================================
    // POST /api/v1/sales/sales-api/reserve-number
    // =========================================================

    public function reserveNumber()
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        $data = $this->getRequestData();

        if (!is_array($data)) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Format request tidak valid.'
            );
        }

        $reservationKey = trim(
            (string) ($data['reservation_key'] ?? '')
        );

        $manualNumber = isset($data['sale_number'])
            ? trim((string) $data['sale_number'])
            : null;

        if ($reservationKey === '') {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                'Reservation key wajib dikirim.'
            );
        }

        if (strlen($reservationKey) > 128) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                'Reservation key maksimal 128 karakter.'
            );
        }

        // String kosong diperlakukan sebagai tidak mengirim nomor manual.
        if ($manualNumber === '') {
            $manualNumber = null;
        }

        if ($manualNumber !== null && strlen($manualNumber) > 100) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                'Nomor transaksi terlalu panjang.'
            );
        }

        try {
            $reservation = $this->salesService->reserveSaleNumber(
                $reservationKey,
                $userId,
                $manualNumber
            );

            return $this->apiOk(
                $reservation,
                'Nomor transaksi berhasil direservasi.'
            );
        } catch (DomainException $e) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        } catch (InvalidArgumentException $e) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        } catch (RuntimeException $e) {
            // Kesalahan runtime tidak otomatis berarti konflik bisnis.
            $this->logError('reserveNumber', $e);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Gagal memproses reservasi nomor transaksi.'
            );
        } catch (Throwable $e) {
            $this->logError('reserveNumber', $e);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Terjadi kesalahan internal saat reservasi nomor transaksi.'
            );
        }
    }

    /*  public function reserveNumber()
     {
         $userId = $this->requireAuth();

         if ($userId < 1) {
             return $this->unauthenticatedResponse();
         }

         $data = $this->getRequestData();

         if (!is_array($data)) {
             return $this->apiFail(
                 ApiErrorCode::BAD_REQUEST,
                 'Format request tidak valid.'
             );
         }

         $reservationKey = trim(
             (string) ($data['reservation_key'] ?? '')
         );

         $manualNumber = isset($data['sale_number'])
             ? trim((string) $data['sale_number'])
             : null;

         if ($reservationKey === '') {
             return $this->apiFail(
                 ApiErrorCode::VALIDATION_ERROR,
                 'Reservation key wajib dikirim.'
             );
         }

         try {
             $reservation = $this->salesService->reserveSaleNumber(
                 $reservationKey,
                 $userId,
                 $manualNumber
             );

             return $this->apiOk(
                 $reservation,
                 'Nomor transaksi berhasil direservasi.'
             );
         } catch (DomainException $e) {
             return $this->apiFail(
                 ApiErrorCode::CONFLICT,
                 $e->getMessage()
             );
         } catch (InvalidArgumentException $e) {
             return $this->apiFail(
                 ApiErrorCode::VALIDATION_ERROR,
                 $e->getMessage()
             );
         } catch (RuntimeException $e) {
             $this->logError('reserveNumber', $e);

             return $this->apiFail(
                 ApiErrorCode::CONFLICT,
                 $e->getMessage()
             );
         } catch (Throwable $e) {
             $this->logError('reserveNumber', $e);

             return $this->apiFail(
                 ApiErrorCode::INTERNAL_SERVER_ERROR,
                 'Terjadi kesalahan internal saat reservasi nomor transaksi.'
             );
         }
     } */

    // =========================================================
    // POST /api/v1/sales/sales-api/{id}/post
    // =========================================================
    public function post($id = null)
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        $saleId = $this->normalizeId($id);

        if ($saleId === null) {
            return $this->invalidIdResponse();
        }

        $data = $this->getRequestData();

        if (!is_array($data)) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Format request tidak valid.'
            );
        }

        try {
            $paymentData = is_array($data['payment'] ?? null)
                ? $data['payment']
                : $data;

            $payment = $this->paymentFromRequest($paymentData);

            $this->salesService->postSale(
                $saleId,
                $payment,
                $userId
            );

            $sale = $this->salesService->getSaleDetail($saleId);

            if (!$sale) {
                return $this->apiFail(
                    ApiErrorCode::INTERNAL_SERVER_ERROR,
                    'Penjualan berhasil diposting tetapi detail gagal dimuat.'
                );
            }

            return $this->apiOk(
                $sale,
                'Penjualan berhasil diposting.'
            );
        } catch (DomainException $e) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        } catch (InvalidArgumentException | RuntimeException $e) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        } catch (Throwable $e) {
            $this->logError('post', $e, [
                'sale_id' => $saleId,
            ]);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Terjadi kesalahan saat memposting penjualan.'
            );
        }
    }

    // =========================================================
    // POST /api/v1/sales/sales-api/{id}/hold
    // =========================================================
    public function hold($id = null)
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        $saleId = $this->normalizeId($id);

        if ($saleId === null) {
            return $this->invalidIdResponse();
        }

        try {
            $this->salesService->holdSale($saleId, $userId);

            $sale = $this->salesService->getSaleDetail($saleId);

            return $this->apiOk(
                $sale,
                'Transaksi berhasil ditahan.'
            );
        } catch (DomainException $e) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        } catch (InvalidArgumentException | RuntimeException $e) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        } catch (Throwable $e) {
            $this->logError('hold', $e, [
                'sale_id' => $saleId,
            ]);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Terjadi kesalahan saat menahan transaksi.'
            );
        }
    }

    // =========================================================
    // POST /api/v1/sales/sales-api/resume/{id}
    // =========================================================
    public function resume($id = null)
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        $saleId = $this->normalizeId($id);

        if ($saleId === null) {
            return $this->invalidIdResponse();
        }

        try {
            $this->salesService->resumeSale($saleId, $userId);

            $sale = $this->salesService->getSaleDetail($saleId);

            return $this->apiOk(
                $sale,
                'Transaksi berhasil dilanjutkan.'
            );
        } catch (DomainException $e) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        } catch (InvalidArgumentException | RuntimeException $e) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        } catch (Throwable $e) {
            $this->logError('resume', $e, [
                'sale_id' => $saleId,
            ]);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Terjadi kesalahan saat melanjutkan transaksi.'
            );
        }
    }

    // =========================================================
    // POST /api/v1/sales/sales-api/{id}/cancel
    // =========================================================
    public function cancel($id = null)
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        $saleId = $this->normalizeId($id);

        if ($saleId === null) {
            return $this->invalidIdResponse();
        }

        $restoreHeld = filter_var(
            $this->request->getGet('restore_held') ?? '0',
            FILTER_VALIDATE_BOOLEAN
        );

        try {
            $this->salesService->cancelSale(
                $saleId,
                $userId,
                $restoreHeld
            );

            $sale = $this->salesService->getSaleDetail($saleId);

            $message = $restoreHeld
                ? 'Transaksi dikembalikan ke daftar tertahan.'
                : 'Transaksi berhasil dibatalkan.';

            return $this->apiOk($sale, $message);
        } catch (DomainException $e) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        } catch (InvalidArgumentException | RuntimeException $e) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        } catch (Throwable $e) {
            $this->logError('cancel', $e, [
                'sale_id'     => $saleId,
                'restore_held' => $restoreHeld,
            ]);

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Terjadi kesalahan saat membatalkan penjualan.'
            );
        }
    }

    // =========================================================
    // HELPERS
    // =========================================================

    private function requireAuth(): int
    {
        return (int) (auth()->id() ?? 0);
    }

    private function unauthenticatedResponse()
    {
        return $this->apiFail(
            ApiErrorCode::UNAUTHENTICATED,
            'User tidak terautentikasi.'
        );
    }

    private function invalidIdResponse()
    {
        return $this->apiFail(
            ApiErrorCode::INVALID_ID,
            'ID penjualan tidak valid.'
        );
    }

    /**
     * Hanya menerima bilangan bulat positif.
     * Menolak desimal, notasi eksponen, nol, dan angka di luar batas integer.
     */
    private function normalizeId(mixed $id): ?int
    {
        if (is_int($id)) {
            return $id > 0 ? $id : null;
        }

        if (!is_string($id) && !is_numeric($id)) {
            return null;
        }

        $value = trim((string) $id);

        if ($value === '' || !preg_match('/^[1-9][0-9]*$/D', $value)) {
            return null;
        }

        $validated = filter_var(
            $value,
            FILTER_VALIDATE_INT,
            ['options' => ['min_range' => 1]]
        );

        return $validated === false ? null : $validated;
    }

    private function getIdempotencyKey(): ?string
    {
        $key = trim(
            $this->request->getHeaderLine('Idempotency-Key')
        );

        return $key === '' ? null : $key;
    }

    private function paymentFromRequest(array $data): array
    {
        $settlementMode = trim(
            (string) ($data['settlement_mode'] ?? '')
        );

        if (!in_array($settlementMode, self::SETTLEMENT_MODES, true)) {
            throw new InvalidArgumentException(
                'Mode pembayaran tidak valid.'
            );
        }

        $appliedAmount = $data['applied_amount']
            ?? $data['amount']
            ?? 0;

        $amountReceived = $data['amount_received']
            ?? $appliedAmount;

        $changeAmount = $data['change_amount'] ?? 0;

        $paymentMethod = $data['payment_method'] ?? null;

        if ($paymentMethod !== null) {
            $paymentMethod = trim((string) $paymentMethod);

            if (!in_array($paymentMethod, self::PAYMENT_METHODS, true)) {
                throw new InvalidArgumentException(
                    'Metode pembayaran tidak valid.'
                );
            }
        }

        return [
            'settlement_mode'   => $settlementMode,
            'amount'            => $appliedAmount,
            'applied_amount'    => $appliedAmount,
            'amount_received'   => $amountReceived,
            'change_amount'     => $changeAmount,
            'payment_method'    => $paymentMethod,
            'reference_number'  => $this->nullableString(
                $data['reference_number'] ?? null
            ),
            'due_date'          => $this->nullableString(
                $data['due_date'] ?? null
            ),
            'payment_confirmed' => $this->normalizeBoolean(
                $data['payment_confirmed'] ?? false
            ),
            'buyer_name'        => $this->nullableString(
                $data['buyer_name'] ?? null
            ),
            'buyer_phone'       => $this->nullableString(
                $data['buyer_phone'] ?? null
            ),
            'collateral_note'   => $this->nullableString(
                $data['collateral_note'] ?? null
            ),
        ];
    }

    /**
     * Konversi boolean yang ketat.
     * String "false" tidak boleh berubah menjadi true.
     */
    private function normalizeBoolean(mixed $value): bool
    {
        if (is_bool($value)) {
            return $value;
        }

        if (is_int($value) && ($value === 0 || $value === 1)) {
            return $value === 1;
        }

        if (is_string($value)) {
            $normalized = strtolower(trim($value));

            if (in_array($normalized, ['1', 'true', 'yes', 'on'], true)) {
                return true;
            }

            if (in_array($normalized, ['0', 'false', 'no', 'off', ''], true)) {
                return false;
            }
        }

        throw new InvalidArgumentException(
            'Nilai payment_confirmed harus berupa boolean.'
        );
    }

    private function nullableString(mixed $value): ?string
    {
        if ($value === null) {
            return null;
        }

        if (!is_scalar($value)) {
            throw new InvalidArgumentException(
                'Format nilai teks tidak valid.'
            );
        }

        $value = trim((string) $value);

        return $value === '' ? null : $value;
    }

    private function logError(
        string $action,
        Throwable $e,
        array $context = []
    ): void {
        $requestId = $this->request->getHeaderLine('X-Request-Id');

        if ($requestId === '') {
            $requestId = bin2hex(random_bytes(8));
        }

        log_message('error', '[SalesApiController] {payload}', [
            'payload' => json_encode([
                'controller' => self::class,
                'action'     => $action,
                'request_id' => $requestId,
                'context'    => $context,
                'message'    => $e->getMessage(),
                'class'      => get_class($e),
                'file'       => $e->getFile(),
                'line'       => $e->getLine(),
            ], JSON_UNESCAPED_SLASHES | JSON_PARTIAL_OUTPUT_ON_ERROR),
        ]);
    }
}
