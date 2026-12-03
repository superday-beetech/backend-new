<?php

declare(strict_types=1);

use App\Enum\ApiErrorCode;
use App\Libraries\Api\ProblemDetails;
use CodeIgniter\HTTP\Response;
use CodeIgniter\HTTP\UserAgent;
use CodeIgniter\Test\CIUnitTestCase;
use Config\App;

final class ProblemDetailsTest extends CIUnitTestCase
{
    private function makeRequest(
        string $requestId = ''
    ): \CodeIgniter\HTTP\IncomingRequest {
        $config = new \Config\App();

        $uri = new \CodeIgniter\HTTP\URI('http://localhost/');

        $userAgent = new UserAgent();

        $request = new \CodeIgniter\HTTP\IncomingRequest(
            $config,
            $uri,
            null,
            $userAgent
        );

        if ($requestId !== '') {
            $request->setHeader('X-Request-ID', $requestId);
        }

        return $request;
    }



    private function makeResponse(): Response
    {
        return new Response(new App());
    }

    public function testRespondReturnsProblemJson(): void
    {
        $response = ProblemDetails::respond(
            $this->makeResponse(),
            $this->makeRequest('request-123456'),
            ApiErrorCode::NOT_FOUND,
            404,
            'Data tidak ditemukan.'
        );

        $payload = json_decode($response->getBody(), true);

        $this->assertSame(404, $response->getStatusCode());
        $this->assertStringContainsString(
            'application/problem+json',
            $response->getHeaderLine('Content-Type')
        );
        $this->assertSame('no-store', $response->getHeaderLine('Cache-Control'));
        $this->assertSame('request-123456', $payload['request_id']);
        $this->assertSame('NOT_FOUND', $payload['code']);
        $this->assertSame('Data tidak ditemukan.', $payload['detail']);
    }

    public function testValidRequestIdIsPreserved(): void
    {
        $response = ProblemDetails::respond(
            $this->makeResponse(),
            $this->makeRequest('acn.req-123456'),
            ApiErrorCode::BAD_REQUEST,
            400,
            'Request tidak valid.'
        );

        $this->assertSame(
            'acn.req-123456',
            $response->getHeaderLine('X-Request-ID')
        );
    }

    public function testInvalidRequestIdIsReplaced(): void
    {
        $response = ProblemDetails::respond(
            $this->makeResponse(),
            $this->makeRequest('invalid id'),
            ApiErrorCode::BAD_REQUEST,
            400,
            'Request tidak valid.'
        );

        $requestId = $response->getHeaderLine('X-Request-ID');

        $this->assertMatchesRegularExpression(
            '/^[a-f0-9]{32}$/',
            $requestId
        );
    }

    public function testInternalServerErrorHidesSensitiveDetail(): void
    {
        $response = ProblemDetails::respond(
            $this->makeResponse(),
            $this->makeRequest(),
            ApiErrorCode::INTERNAL_SERVER_ERROR,
            500,
            'SQL password=secret123'
        );

        $payload = json_decode($response->getBody(), true);

        $this->assertSame(
            'Terjadi kesalahan pada server. Silakan coba kembali.',
            $payload['detail']
        );
        $this->assertStringNotContainsString(
            'secret123',
            $response->getBody()
        );
    }

    public function testServerErrorDoesNotExposeErrorsOrExtensions(): void
    {
        $response = ProblemDetails::respond(
            $this->makeResponse(),
            $this->makeRequest(),
            ApiErrorCode::INTERNAL_SERVER_ERROR,
            500,
            'Internal error',
            ['password' => 'secret'],
            [],
            ['debug_info' => 'internal trace']
        );

        $payload = json_decode($response->getBody(), true);

        $this->assertArrayNotHasKey('errors', $payload);
        $this->assertArrayNotHasKey('debug_info', $payload);
    }

    public function testExtensionsCannotOverwriteReservedFields(): void
    {
        $response = ProblemDetails::respond(
            $this->makeResponse(),
            $this->makeRequest(),
            ApiErrorCode::NOT_FOUND,
            404,
            'Data tidak ditemukan.',
            [],
            [],
            [
                'status' => 200,
                'title' => 'Manipulated',
                'request_id' => 'fake',
                'custom_context' => 'organization',
            ]
        );

        $payload = json_decode($response->getBody(), true);

        $this->assertSame(404, $payload['status']);
        $this->assertSame('Resource Not Found', $payload['title']);
        $this->assertNotSame('fake', $payload['request_id']);
        $this->assertSame('organization', $payload['custom_context']);
    }

    public function testInvalidStatusIsNormalizedToServerError(): void
    {
        $response = ProblemDetails::respond(
            $this->makeResponse(),
            $this->makeRequest(),
            ApiErrorCode::NOT_FOUND,
            200,
            'Unexpected status'
        );

        $payload = json_decode($response->getBody(), true);

        $this->assertSame(500, $response->getStatusCode());
        $this->assertSame(500, $payload['status']);
        $this->assertSame(
            ApiErrorCode::INTERNAL_SERVER_ERROR->value,
            $payload['code']
        );
    }
}
