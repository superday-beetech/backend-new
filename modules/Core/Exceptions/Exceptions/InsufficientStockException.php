<?php

declare(strict_types=1);

namespace Modules\Core\Exceptions;

// InsufficientStockException.php (409/422).
final class InsufficientStockException extends BusinessRuleException
{
    public function __construct(public readonly int $productId, ?string $message = null)
    {
        parent::__construct($message ?? "Stok produk ID {$productId} tidak mencukupi.");
    }
}
