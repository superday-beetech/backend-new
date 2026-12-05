<?php

declare(strict_types=1);

namespace Modules\Core\Filters;

use App\Enum\ApiErrorCode;
use App\Libraries\Api\ProblemDetails;
use CodeIgniter\Filters\FilterInterface;
use CodeIgniter\HTTP\IncomingRequest;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Config\AuthPolicy;
use Throwable;

final class OrganizationContextFilter implements FilterInterface
{
    /**
     * Modul yang tidak membutuhkan organisasi aktif.
     */
    private const CONTEXT_FREE_MODULES = [
        'auth',
    ];

    /**
     * Endpoint yang boleh diakses tanpa konteks organisasi aktif.
     *
     * Autentikasi dan permission tetap menjadi tanggung jawab
     * filter/authorization layer masing-masing.
     */
    private const CONTEXT_FREE_ENDPOINTS = [
        // Organization context
        'organization-context',
        'organization-context/index',
        'organization-context/index-context',
        'organization-context/index-available',
        'organization-context/switch-organization',
        'organization-context/clear-context',

        // Organization management
        'organizations',
        'organizations/index',
        'organizations/create-organization',

        // Backend bootstrap
        'navigation-api/sidebar',
    ];

    public function before(RequestInterface $request, $arguments = null)
    {
        if (! $request instanceof IncomingRequest) {
            return is_cli() ? null : $this->deny(
                'ORGANIZATION_CONTEXT_BAD_REQUEST',
                'Request tidak dapat diproses.',
                400
            );
        }

        $path = strtolower(trim((string) $request->getPath(), '/'));
        $apiPrefix = trim(config(AuthPolicy::class)->apiPrefix, '/');

        if (
            $apiPrefix === ''
            || ($path !== $apiPrefix && ! str_starts_with($path, $apiPrefix . '/'))
        ) {
            return null;
        }

        $segments = explode('/', $path);

        // Hanya API versi yang dikenali: /api/v1/{module}/...
        if (
            count($segments) < 3
            || $segments[0] !== $apiPrefix
            || preg_match('/^v[0-9]+$/', $segments[1]) !== 1
        ) {
            return null;
        }

        $module = $segments[2];

        if (in_array($module, self::CONTEXT_FREE_MODULES, true)) {
            return null;
        }

        $endpoint = implode('/', array_slice($segments, 3));

        if (in_array($endpoint, self::CONTEXT_FREE_ENDPOINTS, true)) {
            return null;
        }

        try {
            $user = service('authResolver')->getAuthenticatedUser();

            if ($user === null || (int) $user->id <= 0) {
                return $this->deny(
                    'ORGANIZATION_AUTH_REQUIRED',
                    'Autentikasi diperlukan untuk mengakses layanan organisasi.',
                    401
                );
            }

            $context = service('organizationContext')->getCurrentContext(
                (int) $user->id
            );

            if (
                $context === null
                || empty($context['organization']['id'])
            ) {
                return $this->deny(
                    'ORGANIZATION_CONTEXT_REQUIRED',
                    'Pilih organisasi aktif sebelum mengakses layanan ini.',
                    409
                );
            }

            return null;
        } catch (\InvalidArgumentException) {
            return $this->deny(
                'ORGANIZATION_CONTEXT_INVALID',
                'Organisasi atau unit yang dipilih tidak valid.',
                409
            );
        } catch (Throwable $e) {
            log_message(
                'critical',
                '[Organization Context Filter] '
                    . $e::class . ': ' . $e->getMessage()
            );

            return $this->deny(
                'ORGANIZATION_CONTEXT_UNAVAILABLE',
                'Konteks organisasi tidak dapat divalidasi.',
                503
            );
        }
    }

    public function after(
        RequestInterface $request,
        ResponseInterface $response,
        $arguments = null
    ): void {
    }

    private function deny(
        string $error,
        string $message,
        int $status
    ): ResponseInterface {
        $code = match ($status) {
            400 => ApiErrorCode::BAD_REQUEST,
            401 => ApiErrorCode::UNAUTHENTICATED,
            409 => ApiErrorCode::CONFLICT,
            503 => ApiErrorCode::SERVICE_UNAVAILABLE,
            default => ApiErrorCode::fromHttpStatus($status),
        };

        return ProblemDetails::respond(
            service('response')->setHeader('Cache-Control', 'no-store'),
            service('request'),
            $code,
            $status,
            $message,
        );
    }
}
