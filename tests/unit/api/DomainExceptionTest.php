<?php

declare(strict_types=1);

use App\Enum\ApiErrorCode;
use Modules\Core\Exceptions\DomainException;
use PHPUnit\Framework\TestCase;

final class DomainExceptionTest extends TestCase
{
    public function testConstructorInfersErrorCode(): void
    {
        $exception = new DomainException(
            'Data tidak ditemukan.',
            404
        );

        $this->assertSame(404, $exception->getStatusCode());
        $this->assertSame(
            ApiErrorCode::NOT_FOUND,
            $exception->getErrorCode()
        );
    }

    public function testValidationFactory(): void
    {
        $exception = DomainException::validation(
            'Validasi gagal.'
        );

        $this->assertSame(422, $exception->getStatusCode());
        $this->assertSame(
            ApiErrorCode::VALIDATION_ERROR,
            $exception->getErrorCode()
        );
        $this->assertSame(
            ['Validasi gagal.'],
            $exception->getErrors()
        );
    }

    public function testNotFoundFactory(): void
    {
        $exception = DomainException::notFound(
            'Produk tidak ditemukan.'
        );

        $this->assertSame(404, $exception->getStatusCode());
        $this->assertSame(
            ApiErrorCode::NOT_FOUND,
            $exception->getErrorCode()
        );
    }

    public function testConflictFactory(): void
    {
        $exception = DomainException::conflict(
            'Data sudah digunakan.'
        );

        $this->assertSame(409, $exception->getStatusCode());
        $this->assertSame(
            ApiErrorCode::CONFLICT,
            $exception->getErrorCode()
        );
    }

    public function testPreviousExceptionIsPreserved(): void
    {
        $previous = new RuntimeException('Original error.');

        $exception = new DomainException(
            'Business error.',
            422,
            [],
            ApiErrorCode::DOMAIN_ERROR,
            $previous
        );

        $this->assertSame($previous, $exception->getPrevious());
    }

    public function testInvalidStatusIsRejected(): void
    {
        $this->expectException(InvalidArgumentException::class);

        new DomainException('Invalid status.', 200);
    }
}
