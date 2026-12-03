<?php

declare(strict_types=1);

namespace App\Core;

use App\Enum\ApiErrorCode;
use App\Libraries\Pagination\PaginationRequest;
use App\Libraries\Pagination\PaginationResult;
use CodeIgniter\Database\Exceptions\DatabaseException;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use CodeIgniter\RESTful\ResourceController;
use InvalidArgumentException;
use Modules\Core\Exceptions\DomainException;
use Psr\Log\LoggerInterface;
use Throwable;

class ApiController extends ResourceController
{
    protected $format = 'json';

    /** Default per_page jika klien tidak mengirim. */
    protected int $defaultPerPage = 20;

    /** Cap maksimum per_page. */
    protected int $maxPerPage = 100;

    public function initController(
        RequestInterface $request,
        ResponseInterface $response,
        LoggerInterface $logger
    ) {
        parent::initController($request, $response, $logger);
    }

    /**
     * Mengambil user ID dari CodeIgniter Shield.
     *
     * @deprecated Tipe kembalian campuran (int|ResponseInterface) menyulitkan
     *             pemanggil. Gunakan requireUserId() atau cek auth()->id()
     *             langsung seperti di SalesApiController.
     */
    protected function getUserId(): int|ResponseInterface
    {
        $userId = (int) (service('authResolver')->getAuthenticatedUser()?->id ?? 0);

        if ($userId < 1) {
            return $this->apiFail(
                ApiErrorCode::UNAUTHENTICATED,
                'User tidak terautentikasi.'
            );
        }

        return $userId;
    }

    protected function requireUserId(): int
    {
        $userId = (int) (service('authResolver')->getAuthenticatedUser()?->id ?? 0);

        if ($userId < 1) {
            throw DomainException::unauthorized('User tidak terautentikasi.');
        }

        return $userId;
    }

    /**
     * Mengambil parameter pagination dari HTTP Request.
     */
    protected function getPaginationRequest(): PaginationRequest
    {
        $rawPage    = $this->request->getGet('page');
        $rawPerPage = $this->request->getGet('per_page');

        $page = $rawPage === null
            ? 1
            : max(1, (int) $rawPage);

        $perPage = $rawPerPage === null
            ? $this->defaultPerPage
            : (int) $rawPerPage;

        $perPage = min(max($perPage, 1), $this->maxPerPage);

        return PaginationRequest::fromArray([
            'page'     => $page,
            'per_page' => $perPage,
        ]);
    }

    /**
     * Response sukses standar untuk data berpaginasi.
     *
     * @param array<int, mixed>    $items
     * @param array<string, mixed> $extraMeta
     */
    protected function jsonPaginated(
        array $items,
        PaginationResult $pagination,
        string $message = 'Data berhasil dimuat.',
        int $status = 200,
        array $extraMeta = []
    ): ResponseInterface {
        $meta = array_merge(
            ['pagination' => $pagination->toArray()],
            $extraMeta
        );

        return $this->apiOk(
            data: $items,
            message: $message,
            status: $status,
            meta: $meta
        );
    }

    /**
     * Response sukses standar REST API.
     *
     * @param mixed  $data    Payload utama (array/objek/null).
     * @param string $message Pesan manusiawi.
     * @param int    $status  HTTP status (default 200).
     * @param array  $meta    Metadata tambahan (pagination, dsb).
     */
    protected function apiOk(
        mixed $data = null,
        string $message = 'Success',
        int $status = 200,
        array $meta = []
    ): ResponseInterface {
        $payload = [
            'error'   => false,
            'message' => $message,
            'data'    => $data,
        ];

        if ($meta !== []) {
            $payload['meta'] = $meta;
        }

        return $this->response
            ->setStatusCode($status)
            ->setJSON($payload);
    }

    /**
     * Response error standar REST API (RFC 9457 Problem Details).
     *
     * Pemakaian:
     *   $this->apiFail(ApiErrorCode::INTERNAL_SERVER_ERROR, 'Gagal memuat pengaturan.');
     *   $this->apiFail(ApiErrorCode::INVALID_ID, 'ID tidak valid.', instance: '/organizations/abc123');
     *   $this->apiFail(
     *       ApiErrorCode::VALIDATION_ERROR,
     *       'Validasi gagal.',
     *       extensions: ['errors' => $errors]
     *   );
     */
    protected function apiFail(
        ApiErrorCode|string $code,
        string|int|null $detail = null,
        string|int|array|null $instanceOrStatus = null,
        array $extensions = [],
        ?int $statusOverride = null
    ): ResponseInterface {
        // Kompatibilitas pemanggilan lama:
        // apiFail('Pesan error', 400)
        // apiFail('Pesan error', 422, ['errors' => ...])
        if (is_int($detail)) {
            $legacyDetail = (string) $code;
            $legacyStatus = $detail;

            if (is_array($instanceOrStatus)) {
                $extensions = $instanceOrStatus;
                $instance = null;
            } else {
                $instance = is_string($instanceOrStatus)
                    ? $instanceOrStatus
                    : null;
            }

            $resolvedCode = ApiErrorCode::fromHttpStatus($legacyStatus);
            $detail = $legacyDetail;
            $statusOverride = $legacyStatus;
        } else {
            if ($code instanceof ApiErrorCode) {
                $resolvedCode = $code;
            } else {
                $resolvedCode = ApiErrorCode::tryFrom(strtoupper($code))
                    ?? ApiErrorCode::DOMAIN_ERROR;

                // Kode kustom (mis. INSUFFICIENT_STOCK) tetap dikirim ke klien.
                if (
                    $resolvedCode === ApiErrorCode::DOMAIN_ERROR
                    && strtoupper($code) !== 'DOMAIN_ERROR'
                    && preg_match('/^[A-Z][A-Z0-9_]{2,63}$/', strtoupper($code)) === 1
                ) {
                    $extensions = ['code' => strtoupper($code)] + $extensions;
                }
            }

            $instance = is_string($instanceOrStatus)
                ? $instanceOrStatus
                : null;

            if (is_int($instanceOrStatus)) {
                $statusOverride ??= $instanceOrStatus;
            } elseif (is_array($instanceOrStatus)) {
                $extensions = $instanceOrStatus;
            }
        }

        $detail = $detail ?? '';

        $status = $statusOverride ?? $resolvedCode->defaultHttpStatus();

        if ($status < 400 || $status > 599) {
            throw new \InvalidArgumentException(
                "HTTP error status tidak valid: {$status}."
            );
        }

        $payload = [
            'type'   => $resolvedCode->typeUri(),
            'title'  => $resolvedCode->defaultTitle(),
            'status' => $status,
            'detail' => $detail,
        ];

        if ($instance !== null && $instance !== '') {
            $payload['instance'] = $instance;
        }

        // Extensions tidak boleh menimpa properti standar RFC 9457.
        $payload += $extensions;

        return $this->response
            ->setStatusCode($status)
            ->setContentType('application/problem+json')
            ->setJSON($payload);
    }

    /**
     * Validasi ID bilangan bulat positif tanpa awalan nol.
     */
    protected function validId(mixed $id): ?int
    {
        if (is_int($id)) {
            return $id >= 1 ? $id : null;
        }

        if (!is_string($id) || preg_match('/^[1-9][0-9]*$/D', $id) !== 1) {
            return null;
        }

        $validated = filter_var($id, FILTER_VALIDATE_INT, [
            'options' => [
                'min_range' => 1,
            ],
        ]);

        return $validated !== false ? $validated : null;
    }

    /**
     * Mengambil data request berdasarkan Content-Type.
     */
    protected function getRequestData(): ?array
    {
        $contentType = strtolower(
            $this->request->getHeaderLine('Content-Type')
        );

        if (str_contains($contentType, 'application/json')) {
            try {
                $data = $this->request->getJSON(true);

                return is_array($data) ? $data : null;
            } catch (Throwable) {
                return null;
            }
        }

        $method = strtolower($this->request->getMethod());

        if (
            str_contains($contentType, 'application/x-www-form-urlencoded')
            && in_array($method, ['put', 'patch', 'delete'], true)
        ) {
            $data = $this->request->getRawInput();

            return is_array($data) && $data !== [] ? $data : null;
        }
        if (
            !str_contains($contentType, 'application/x-www-form-urlencoded')
            && !str_contains($contentType, 'multipart/form-data')
            && trim((string) $this->request->getBody()) !== ''
        ) {
            return null; // body ada, tetapi Content-Type bukan JSON/form
        }

        $data = $this->request->getPost();

        return $data !== [] ? $data : null;
    }

    /**
     * Penanganan exception terpusat.
     */
    protected function handleException(
        Throwable $e,
        string $fallback = 'Terjadi kesalahan pada server.'
    ): ResponseInterface {
        // 1. Exception aturan bisnis / domain modul Core.
        if ($e instanceof DomainException) {
            $errors = $e->getErrors();
            $status = $e->getStatusCode();

            if ($status < 400 || $status > 599) {
                $status = null; // pakai status bawaan kode error
            }

            return $this->apiFail(
                code: $e->getErrorCode(),
                detail: $e->getMessage(),
                extensions: $errors !== [] ? ['errors' => $errors] : [],
                statusOverride: $status
            );
        }

        // 2. Konflik dari \DomainException bawaan PHP
        //    (mis. Idempotency-Key dipakai untuk payload berbeda).
        if ($e instanceof \DomainException) {
            return $this->apiFail(
                ApiErrorCode::CONFLICT,
                $e->getMessage()
            );
        }

        // 3. Validasi: \InvalidArgumentException global. Kelas
        //    CodeIgniter\Exceptions\InvalidArgumentException adalah turunannya,
        //    jadi keduanya tertangkap di sini.
        if ($e instanceof InvalidArgumentException) {
            return $this->apiFail(
                ApiErrorCode::VALIDATION_ERROR,
                $e->getMessage()
            );
        }

        // 4. Kesalahan database.
        if ($e instanceof DatabaseException) {
            log_message(
                'error',
                '[DATABASE ERROR] {message}',
                ['message' => $e->getMessage()]
            );

            return $this->apiFail(
                ApiErrorCode::DATABASE_ERROR,
                $fallback
            );
        }

        // 5. Kesalahan tak terduga.
        log_message(
            'error',
            '[API ERROR] ' . $e::class . ': ' . $e->getMessage()
            . ' @' . $e->getFile() . ':' . $e->getLine()
            . ' request_id=' . ($_SERVER['HTTP_X_REQUEST_ID'] ?? '-')
        );

        return $this->apiFail(
            ApiErrorCode::INTERNAL_SERVER_ERROR,
            $fallback
        );
    }
}
