<?php

declare(strict_types=1);

namespace App\Libraries\Api;

use App\Enum\ApiErrorCode;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Throwable;

/**
 * Single response factory for ACN API errors (RFC 9457).
 *
 * Domain/services should throw DomainException; HTTP layers should call
 * this factory. Never pass internal exception messages to this class.
 */
final class ProblemDetails
{
    private const RESERVED = [
        'type', 'title', 'status', 'detail', 'instance',
    ];

    public static function respond(
        ResponseInterface $response,
        RequestInterface $request,
        ApiErrorCode|string|null $code,
        int $status,
        string $detail,
        array $errors = [],
        array $headers = [],
        array $extensions = [],
        ?string $instance = null,
    ): ResponseInterface {
        if ($status < 400 || $status > 599) {
            $status = 500;
        }

        $resolved = $code instanceof ApiErrorCode
            ? $code
            : (is_string($code) ? ApiErrorCode::tryFrom(strtoupper($code)) : null);

        // A known enum must agree with the actual HTTP status.
        if ($resolved === null || $resolved->defaultHttpStatus() !== $status) {
            $resolved = ApiErrorCode::fromHttpStatus($status);
        }

        $customCode = is_string($code)
            && ApiErrorCode::tryFrom(strtoupper($code)) === null
            && preg_match('/^[A-Z][A-Z0-9_]{2,63}$/', strtoupper($code)) === 1
                ? strtoupper($code)
                : null;

        $requestId = trim($request->getHeaderLine('X-Request-ID'));
        if (preg_match('/^[A-Za-z0-9._-]{8,64}$/', $requestId) !== 1) {
            try {
                $requestId = bin2hex(random_bytes(16));
            } catch (Throwable) {
                $requestId = str_replace('.', '', uniqid('req', true));
            }
        }

        $path = '/'.ltrim((string) $request->getUri()->getPath(), '/');
        if ($path === '/') {
            $path = '/';
        }

        $safeDetail = $status >= 500
            ? 'Terjadi kesalahan pada server. Silakan coba kembali.'
            : trim($detail);

        if ($safeDetail === '') {
            $safeDetail = $resolved->defaultTitle();
        }

        $payload = [
            'type'       => $resolved->typeUri(),
            'title'      => $resolved->defaultTitle(),
            'status'     => $status,
            'detail'     => $safeDetail,
            'instance'   => ($instance !== null && trim($instance) !== '') ? $instance : $path,
            'code'       => $customCode ?? $resolved->value,
            'request_id' => $requestId,
        ];

        if ($status < 500 && $errors !== []) {
            $payload['errors'] = $errors;
        }
        foreach (($status < 500 ? $extensions : []) as $name => $value) {
            if (
                is_string($name)
                && preg_match('/^[a-z][a-z0-9_]{0,63}$/i', $name) === 1
                && ! in_array($name, [...self::RESERVED, 'code', 'request_id', 'errors'], true)
            ) {
                $payload[$name] = $value;
            }
        }

        // Extensions may not overwrite RFC 9457 fields or trace identity.
        foreach ($headers as $name => $value) {
            if (is_string($name) && is_scalar($value)) {
                $response->setHeader($name, (string) $value);
            }
        }

        return $response
            ->setStatusCode($status)
            ->setHeader('X-Request-ID', $requestId)
            ->setJSON($payload)
            ->removeHeader('Cache-Control')
            ->setHeader('Cache-Control', 'no-store')
            ->setContentType('application/problem+json', 'UTF-8');
    }

    /**
     * Detect API requests without turning ordinary browser pages into JSON.
     */
    public static function isApiRequest(RequestInterface $request): bool
    {
        $path = trim((string) $request->getUri()->getPath(), '/');
        $prefix = trim((string) (config('AuthPolicy')->apiPrefix ?? 'api'), '/');

        return ($prefix !== '' && ($path === $prefix || str_starts_with($path, $prefix . '/')))
            || str_contains(strtolower($request->getHeaderLine('Accept')), 'application/json')
            || str_contains(strtolower($request->getHeaderLine('Content-Type')), 'application/json');
    }
}
