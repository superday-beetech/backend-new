<?php

declare(strict_types=1);

namespace Modules\Core\Services;

use CodeIgniter\HTTP\IncomingRequest;
use InvalidArgumentException;

/**
 * Resolves the active organization for the current authenticated request.
 *
 * Browser session context is persisted server-side. Bearer-token context is
 * request-scoped and must be supplied explicitly on every request.
 */
final class OrganizationContextResolver
{
    public const ORGANIZATION_HEADER = 'X-Organization-Id';
    public const UNIT_HEADER = 'X-Organization-Unit-Id';

    public function __construct(
        private ?OrganizationContextService $contextService = null,
        private ?IncomingRequest $request = null
    ) {
        $this->contextService ??= service('organizationContext');
        $this->request ??= service('request');
    }

    public function resolve(int $userId): ?array
    {
        if ($userId <= 0) {
            return null;
        }

        $authResolver = service('authResolver');
        $method = $authResolver->getAuthenticationMethod();

        if ($method === 'session') {
            return $this->contextService->getSessionContext($userId);
        }

        if ($method !== 'token') {
            return null;
        }

        $organizationId = $this->positiveIntegerHeader(self::ORGANIZATION_HEADER);

        if ($organizationId === null) {
            return null;
        }

        $unitId = $this->optionalPositiveIntegerHeader(self::UNIT_HEADER);

        if ($unitId === false) {
            return null;
        }

        try {
            return $this->contextService->getContextForSelection(
                $userId,
                $organizationId,
                $unitId
            );
        } catch (InvalidArgumentException $e) {
            log_message('warning', '[OrganizationContextResolver] Invalid token context: ' . $e->getMessage());

            return null;
        }
    }

    public function isTokenRequest(): bool
    {
        return service('authResolver')->getAuthenticationMethod() === 'token';
    }

    private function positiveIntegerHeader(string $name): ?int
    {
        $value = trim($this->request->getHeaderLine($name));

        if ($value === '' || preg_match('/^[1-9][0-9]*$/D', $value) !== 1) {
            return null;
        }

        $parsed = filter_var($value, FILTER_VALIDATE_INT);

        return $parsed !== false && $parsed > 0 ? $parsed : null;
    }

    /**
     * @return int|null|false Null means omitted; false means malformed.
     */
    private function optionalPositiveIntegerHeader(string $name): int|null|false
    {
        $value = trim($this->request->getHeaderLine($name));

        if ($value === '') {
            return null;
        }

        if (preg_match('/^[1-9][0-9]*$/D', $value) !== 1) {
            return false;
        }

        $parsed = filter_var($value, FILTER_VALIDATE_INT);

        return $parsed !== false && $parsed > 0 ? $parsed : false;
    }
}
