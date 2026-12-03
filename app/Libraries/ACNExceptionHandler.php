<?php

declare(strict_types=1);

namespace App\Libraries;

use App\Enum\ApiErrorCode;
use App\Libraries\Api\ProblemDetails;
use CodeIgniter\Debug\BaseExceptionHandler;
use CodeIgniter\Debug\ExceptionHandlerInterface;
use CodeIgniter\HTTP\IncomingRequest;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Modules\Core\Exceptions\DomainException;
use Throwable;

class ACNExceptionHandler extends BaseExceptionHandler implements ExceptionHandlerInterface
{
    public function handle(
        Throwable $exception,
        RequestInterface $request,
        ResponseInterface $response,
        int $statusCode,
        int $exitCode,
    ): void {
        // Browser HTML development tetap memakai halaman debug ACN.
        if (
            $request instanceof IncomingRequest
            && str_contains($request->getHeaderLine('Accept'), 'text/html')
            && ! ProblemDetails::isApiRequest($request)
            && ENVIRONMENT === 'development'
        ) {
            $this->render(
                $exception,
                $statusCode,
                APPPATH . 'Views/errors/html/error_exception.php',
            );

            exit($exitCode);
        }

        if (ProblemDetails::isApiRequest($request)) {
            $status = $exception instanceof DomainException
                ? $exception->getStatusCode()
                : $statusCode;

            $code = $exception instanceof DomainException
                ? $exception->getErrorCode()
                : ApiErrorCode::fromHttpStatus($status);

            $detail = $exception instanceof DomainException
                ? $exception->getMessage()
                : 'Terjadi kesalahan pada server. Silakan coba kembali.';

            $errors = $exception instanceof DomainException
                ? $exception->getErrors()
                : [];

            if ($status >= 500) {
                log_message('error', '[API Exception] {class}: {message}', [
                    'class' => $exception::class,
                    'message' => $exception->getMessage(),
                ]);
            }

            ProblemDetails::respond(
                $response,
                $request,
                $code,
                $status,
                $detail,
                $errors,
            );

            $response->send();
            exit($exitCode);
        }

        // Pertahankan perilaku bawaan CI4 untuk CLI dan browser non-API.
        (new \CodeIgniter\Debug\ExceptionHandler(config('Exceptions')))
            ->handle($exception, $request, $response, $statusCode, $exitCode);
    }
}
