<?php

declare(strict_types=1);

namespace Modules\Sales\Controllers\API\V1;

use App\Core\ApiController;
use App\Enum\ApiErrorCode;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use DomainException;
use InvalidArgumentException;
use Modules\Sales\Exceptions\BusinessRuleException;
use Modules\Sales\Exceptions\ConflictException;
use Modules\Sales\Exceptions\InsufficientStockException;
use Modules\Sales\Exceptions\SaleAccessDeniedException;
use Modules\Sales\Exceptions\SaleNotFoundException;
use Modules\Sales\Services\SalesService;
use Psr\Log\LoggerInterface;
use RuntimeException;
use Throwable;
use Modules\Core\Exceptions\DomainException as CoreDomainException;

class SalesApiController extends ApiController
{
    protected SalesService $salesService;

    private string $requestId = '';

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

    // Sama dengan batas di SaleNumberService::MAX_NUMBER_LENGTH.
    private const MAX_MANUAL_NUMBER_LENGTH = 50;

    public function initController(
        RequestInterface $request,
        ResponseInterface $response,
        LoggerInterface $logger
    ) {
        parent::initController($request, $response, $logger);

        $this->initRequestId();

        $this->salesService = new SalesService();
    }

    // =========================================================
    // GET /api/v1/sales/sales-api
    // =========================================================
    public function index()
    {
        $userId = $this->requireAuth();

        if ($userId < 1) {
            return $this->unauthenticatedResponse();
        }

        try {
            $result = $this->salesService->getSales([
    'page'     => $this->request->getGet('page'),
    'per_page' => $this->request->getGet('per_page'),
    'search'   => $this->request->getGet('search'),
    'status'   => $this->request->getGet('status'),
], $userId);

            return $this->apiOk(
                $result,
                'Data penjualan berhasil dimuat.'
            );
        } catch (Throwable $e) {
            return $this->failFromException(
                'index',
                $e,
                'Gagal memuat data penjualan.'
            );
        }
    }

    // =========================================================
    // GET /api/v1/sales/sales-api/{id}
    // =========================================================
    public function show($id = null)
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
            $sale = $this->salesService->getSaleDetail(
                $saleId,
                $userId
            );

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
            return $this->failFromException(
                'show',
                $e,
                'Gagal memuat detail penjualan.',
                ['sale_id' => $saleId]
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

        if ($denied = $this->authorizeSaleInput($data, [], $userId)) {
            return $denied;
        }

        try {
            $saleId = $this->salesService->createDraft(
                $data,
                $userId
            );

            $sale = $this->salesService->getSaleDetail(
                $saleId,
                $userId
            );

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
        } catch (Throwable $e) {
            return $this->failFromException(
                'create',
                $e,
                'Terjadi kesalahan saat membuat penjualan.'
            );
        }
    }



    // =========================================================
    // PUT /api/v1/sales/sales-api/{id}
    // UPDATE DRAFT
    // =========================================================
    public function update($id = null)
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

        $idempotencyKey = $this->getIdempotencyKey();

        if ($idempotencyKey === null) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Idempotency-Key wajib dikirim.'
            );
        }

        if (!$this->isValidIdempotencyKey($idempotencyKey)) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Idempotency-Key tidak valid.'
            );
        }

        if ($denied = $this->authorizeSaleInput($data, [], $userId)) {
            return $denied;
        }

        try {
            $updatedSaleId = $this->salesService->updateDraft(
                $saleId,
                $data,
                $userId,
                $idempotencyKey
            );

            $sale = $this->salesService->getSaleDetail(
                $updatedSaleId,
                $userId
            );

            if (!$sale) {
                $this->logError(
                    'update.detail',
                    new RuntimeException(
                        'Draft berhasil diperbarui tetapi detail tidak ditemukan.'
                    ),
                    ['sale_id' => $saleId]
                );

                return $this->apiFail(
                    ApiErrorCode::INTERNAL_SERVER_ERROR,
                    'Draft berhasil diperbarui tetapi detail gagal dimuat.'
                );
            }

            return $this->apiOk(
                $sale,
                'Draft penjualan berhasil diperbarui.'
            );
        } catch (Throwable $e) {
            return $this->failFromException(
                'update',
                $e,
                'Terjadi kesalahan saat memperbarui draft.',
                ['sale_id' => $saleId]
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

        if (!$this->isValidIdempotencyKey($idempotencyKey)) {
            return $this->apiFail(
                ApiErrorCode::BAD_REQUEST,
                'Idempotency-Key tidak valid (maksimal 128 karakter: huruf, angka, titik, garis bawah, titik dua, tanda hubung).'
            );
        }

        try {
            $payment = $this->paymentFromRequest(
                $data['payment']
            );

            // Data pembayaran tidak ikut dikirim sebagai data penjualan
            // (menghindari hash ganda dan data pembayaran mentah di payload).
            $saleData = $data;
            unset($saleData['payment']);

            if ($denied = $this->authorizeSaleInput($saleData, $payment, $userId)) {
                return $denied;
            }

            $saleId = $this->salesService->checkout(
                $saleData,
                $payment,
                $userId,
                $idempotencyKey
            );

            $sale = $this->salesService->getSaleDetail(
                $saleId,
                $userId
            );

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
        } catch (Throwable $e) {
            return $this->failFromException(
                'checkout',
                $e,
                'Terjadi kesalahan saat menyelesaikan penjualan.'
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

        if (
            $manualNumber !== null
            && strlen($manualNumber) > self::MAX_MANUAL_NUMBER_LENGTH
        ) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                'Nomor transaksi maksimal '
                . self::MAX_MANUAL_NUMBER_LENGTH . ' karakter.'
            );
        }
        // disesuaikan nanti dengan DynamicRoute
        /* if (
            $manualNumber !== null
            && !(auth()->user()?->can('sales.manual_number') ?? false)
        ) {
            return $this->apiFail(
                ApiErrorCode::FORBIDDEN,
                'Anda tidak berhak menggunakan nomor transaksi manual.'
            );
        } */
        // disesuaikan nanti dengan DynamicRoute
        /* if (
            $manualNumber !== null
            && ! service('accessControl')->hasAllPermissions($userId, ['sales.api.sales-api.manual_number'])
        ) {
            return $this->apiFail(
                ApiErrorCode::FORBIDDEN,
                'Anda tidak berhak menggunakan nomor transaksi manual.'
            );
        } */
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
        } catch (Throwable $e) {
            return $this->failFromException(
                'reserveNumber',
                $e,
                'Terjadi kesalahan saat reservasi nomor transaksi.'
            );
        }
    }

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

            if ($denied = $this->authorizeSaleInput([], $payment, $userId)) {
                return $denied;
            }

            $idempotencyKey = $this->getIdempotencyKey();

            if ($idempotencyKey === null) {
                return $this->apiFail(
                    ApiErrorCode::BAD_REQUEST,
                    'Idempotency-Key wajib dikirim.'
                );
            }

            if (!$this->isValidIdempotencyKey($idempotencyKey)) {
                return $this->apiFail(
                    ApiErrorCode::BAD_REQUEST,
                    'Idempotency-Key tidak valid.'
                );
            }


            $this->salesService->postSale(
                $saleId,
                $payment,
                $userId,
                $idempotencyKey
            );

            $sale = $this->salesService->getSaleDetail(
                $saleId,
                $userId
            );

            if (!$sale) {
                $this->logError(
                    'post.detail',
                    new RuntimeException(
                        'Posting berhasil tetapi detail tidak ditemukan.'
                    ),
                    ['sale_id' => $saleId]
                );

                return $this->apiFail(
                    ApiErrorCode::INTERNAL_SERVER_ERROR,
                    'Penjualan berhasil diposting tetapi detail gagal dimuat.'
                );
            }

            return $this->apiOk(
                $sale,
                'Penjualan berhasil diposting.'
            );
        } catch (Throwable $e) {
            return $this->failFromException(
                'post',
                $e,
                'Terjadi kesalahan saat memposting penjualan.',
                ['sale_id' => $saleId]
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

            return $this->saleResponse(
                'hold',
                $saleId,
                $userId,
                'Transaksi berhasil ditahan.'
            );
        } catch (Throwable $e) {
            return $this->failFromException(
                'hold',
                $e,
                'Terjadi kesalahan saat menahan transaksi.',
                ['sale_id' => $saleId]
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

            return $this->saleResponse(
                'resume',
                $saleId,
                $userId,
                'Transaksi berhasil dilanjutkan.'
            );
        } catch (Throwable $e) {
            return $this->failFromException(
                'resume',
                $e,
                'Terjadi kesalahan saat melanjutkan transaksi.',
                ['sale_id' => $saleId]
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

        /*
         try {
            $this->salesService->cancelSale($saleId, $userId);

             return $this->saleResponse(
                 'cancel',
                 $saleId,
                 $userId,
                 'Transaksi berhasil dibatalkan.'
             );
         } catch (Throwable $e) {
             return $this->failFromException(
                 'cancel',
                 $e,
                 'Terjadi kesalahan saat membatalkan penjualan.',
                 ['sale_id' => $saleId]
             );
         } */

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

            $message = $restoreHeld
                ? 'Transaksi dikembalikan ke daftar tertahan.'
                : 'Transaksi berhasil dibatalkan.';

            return $this->saleResponse(
                'cancel',
                $saleId,
                $userId,
                $message
            );
        } catch (Throwable $e) {
            return $this->failFromException(
                'cancel',
                $e,
                'Terjadi kesalahan saat membatalkan penjualan.',
                [
                    'sale_id'      => $saleId,
                    'restore_held' => $restoreHeld,
                ]
            );
        }
    }

    // =========================================================
    // HELPERS
    // =========================================================

    /**
     * Respons detail setelah perubahan status berhasil.
     * Perubahan sudah ter-commit; gagal memuat detail dilaporkan sebagai 500
     * dengan pesan yang jelas, bukan data kosong.
     */
    private function saleResponse(
        string $action,
        int $saleId,
        int $userId,
        string $message
    ) {
        $sale = $this->salesService->getSaleDetail($saleId, $userId);

        if (!$sale) {
            $this->logError(
                $action . '.detail',
                new RuntimeException(
                    'Perubahan status berhasil tetapi detail tidak ditemukan.'
                ),
                ['sale_id' => $saleId]
            );

            return $this->apiFail(
                ApiErrorCode::INTERNAL_SERVER_ERROR,
                'Perubahan berhasil diproses tetapi detail gagal dimuat.'
            );
        }

        return $this->apiOk($sale, $message);
    }

    /**
     * Pemetaan tunggal exception service menjadi respons API.
     *
     * Urutan penting: kelas turunan harus diperiksa sebelum induknya.
     * Exception di luar daftar (termasuk RuntimeException biasa dan error
     * database) adalah kegagalan sistem: dicatat di log, pesan generik ke klien.
     */
    private function failFromException(
        string $action,
        Throwable $e,
        string $fallbackMessage,
        array $context = []
    ) {
        // Exception domain modul Core (mis. organizationContext) dan
        // \DomainException ditangani handler terpusat ApiController.
        if ($e instanceof CoreDomainException || $e instanceof DomainException) {
            return $this->handleException($e, $fallbackMessage);
        }

        if ($e instanceof SaleNotFoundException) {
            return $this->apiFail(
                ApiErrorCode::NOT_FOUND,
                $e->getMessage()
            );
        }

        if ($e instanceof SaleAccessDeniedException) {
            return $this->apiFail(
                ApiErrorCode::FORBIDDEN,
                $e->getMessage()
            );
        }

        // InsufficientStockException turunan BusinessRuleException,
        // jadi harus diperiksa lebih dulu.
        if ($e instanceof InsufficientStockException) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage(),
                extensions: ['code' => 'INSUFFICIENT_STOCK']
            );
        }

        if ($e instanceof ConflictException) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        }

        if ($e instanceof BusinessRuleException) {
            return $this->apiFail(
                ApiErrorCode::DOMAIN_ERROR,
                $e->getMessage()
            );
        }

        if ($e instanceof InvalidArgumentException) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        }

        $this->logError($action, $e, $context);

        return $this->apiFail(
            ApiErrorCode::INTERNAL_SERVER_ERROR,
            $fallbackMessage
        );
    }

    private function requireAuth(): int
    {
        return (int) (service('authResolver')->getAuthenticatedUser()?->id ?? 0);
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
        return $this->validId(is_int($id) ? $id : (is_scalar($id) ? trim((string) $id) : null));
    }

    private function getIdempotencyKey(): ?string
    {
        $key = trim(
            $this->request->getHeaderLine('Idempotency-Key')
        );

        return $key === '' ? null : $key;
    }

    private function isValidIdempotencyKey(string $key): bool
    {
        return preg_match('/^[A-Za-z0-9._:-]{1,128}$/D', $key) === 1;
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

        // $changeAmount = $data['change_amount'] ?? 0;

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
            // 'change_amount'     => $changeAmount,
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

    /**
     * Izin yang bergantung pada isi request (registry hanya tahu endpoint).
     */
    private function authorizeSaleInput(array $saleData, array $payment, int $userId): ?ResponseInterface
    {
        $access = service('accessControl');

        if (
            ($payment['settlement_mode'] ?? 'paid') !== 'paid'
            && ! $access->hasPermission($userId, 'sales.credit')
        ) {
            return $this->apiFail(
                ApiErrorCode::FORBIDDEN,
                'Anda tidak berhak membuat transaksi tempo atau piutang.'
            );
        }

        $hasDiscount = (float) ($saleData['discount_amount'] ?? 0) > 0;

        foreach ((array) ($saleData['items'] ?? []) as $item) {
            if (is_array($item) && (float) ($item['discount_amount'] ?? 0) > 0) {
                $hasDiscount = true;
                break;
            }
        }

        if ($hasDiscount && ! $access->hasPermission($userId, 'sales.discount')) {
            return $this->apiFail(
                ApiErrorCode::FORBIDDEN,
                'Anda tidak berhak memberi diskon.'
            );
        }

        return null;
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

    /**
     * Satu request ID untuk controller dan service (log berkorelasi),
     * dikirim balik di header respons agar bisa dilaporkan klien.
     * Nilai dari klien hanya dipakai bila formatnya aman untuk log.
     */
    private function initRequestId(): void
    {
        $incoming = trim(
            $this->request->getHeaderLine('X-Request-Id')
        );

        $this->requestId = preg_match(
            '/^[A-Za-z0-9._:-]{8,64}$/D',
            $incoming
        ) === 1
            ? $incoming
            : bin2hex(random_bytes(8));

        $_SERVER['HTTP_X_REQUEST_ID'] = $this->requestId;

        $this->response->setHeader('X-Request-Id', $this->requestId);
    }

    private function logError(
        string $action,
        Throwable $e,
        array $context = []
    ): void {
        log_message('error', '[SalesApiController] {payload}', [
            'payload' => json_encode([
                'controller' => self::class,
                'action'     => $action,
                'request_id' => $this->requestId,
                'user_id'    => $this->requireAuth(),
                'context'    => $context,
                'message'    => $e->getMessage(),
                'class'      => get_class($e),
                'file'       => $e->getFile(),
                'line'       => $e->getLine(),
            ], JSON_UNESCAPED_SLASHES | JSON_PARTIAL_OUTPUT_ON_ERROR),
        ]);
    }
}
