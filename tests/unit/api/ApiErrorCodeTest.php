<?php

declare(strict_types=1);

use App\Enum\ApiErrorCode;
use PHPUnit\Framework\TestCase;

final class ApiErrorCodeTest extends TestCase
{
    public function testEveryErrorCodeHasValidHttpStatus(): void
    {
        foreach (ApiErrorCode::cases() as $code) {
            $status = $code->defaultHttpStatus();

            $this->assertGreaterThanOrEqual(400, $status);
            $this->assertLessThanOrEqual(599, $status);
            $this->assertNotEmpty($code->defaultTitle());
        }
    }

    public function testHttpStatusMapping(): void
    {
        $expected = [
            400 => ApiErrorCode::BAD_REQUEST,
            401 => ApiErrorCode::UNAUTHENTICATED,
            403 => ApiErrorCode::FORBIDDEN,
            404 => ApiErrorCode::NOT_FOUND,
            405 => ApiErrorCode::METHOD_NOT_ALLOWED,
            409 => ApiErrorCode::CONFLICT,
            410 => ApiErrorCode::GONE,
            413 => ApiErrorCode::PAYLOAD_TOO_LARGE,
            415 => ApiErrorCode::UNSUPPORTED_MEDIA_TYPE,
            422 => ApiErrorCode::VALIDATION_ERROR,
            429 => ApiErrorCode::TOO_MANY_REQUESTS,
            500 => ApiErrorCode::INTERNAL_SERVER_ERROR,
            502 => ApiErrorCode::BAD_GATEWAY,
            503 => ApiErrorCode::SERVICE_UNAVAILABLE,
            504 => ApiErrorCode::GATEWAY_TIMEOUT,
            501 => ApiErrorCode::INTERNAL_SERVER_ERROR,
        ];

        foreach ($expected as $status => $code) {
            $this->assertSame(
                $code,
                ApiErrorCode::fromHttpStatus($status),
                "Mapping HTTP {$status} tidak sesuai."
            );
        }
    }

    public function testInvalidHttpStatusThrowsException(): void
    {
        $this->expectException(InvalidArgumentException::class);

        ApiErrorCode::fromHttpStatus(200);
    }
}
