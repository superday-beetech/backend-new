<?php

declare(strict_types=1);

namespace Modules\Core\Contracts;

interface OrganizationContextInterface
{
    /**
     * @return array{organization:array,unit:array,available_units:array}|null
     */
    public function getCurrentContext(int $userId): ?array;
}
