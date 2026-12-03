<?php

declare(strict_types=1);

namespace App\Filters;

use App\Enum\ApiErrorCode;
use App\Libraries\Api\ProblemDetails;

use CodeIgniter\Filters\FilterInterface;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;

final class ThrottleFilter implements FilterInterface
{
    /** Argumen: [maksimum, detik]. Default 60 request per menit. */
    public function before(RequestInterface $request, $arguments = null)
    {
        $max    = (int) ($arguments[0] ?? 60);
        $window = (int) ($arguments[1] ?? 60);

        $authHeader = $request->getHeaderLine('Authorization');
        $ip         = $request->getIPAddress();
        $identity   = $authHeader !== ''
            ? 'tk' . hash('sha256', $authHeader)
            : (auth()->loggedIn() ? 'u' . (int) auth()->id() : 'ip' . $ip);

        $path      = $request->getUri()->getPath();
        $throttler = service('throttler');

        // Per identitas, dan batas IP lebih longgar (kasir satu toko berbagi IP;
        // header Authorization acak tidak boleh menghindari batas).
        $limited = $throttler->check('thr_i_' . md5($identity . '|' . $path), $max, $window) === false
            || $throttler->check('thr_p_' . md5($ip), $max * 5, $window) === false;

        if ($limited) {
            return ProblemDetails::respond(
                service('response'),
                $request,
                ApiErrorCode::TOO_MANY_REQUESTS,
                429,
                'Terlalu banyak permintaan. Coba lagi sebentar.',
                [],
                ['Retry-After' => (string) max(1, $throttler->getTokenTime())],
            );
        }

        return null;
    }

    public function after(RequestInterface $request, ResponseInterface $response, $arguments = null)
    {
        return null;
    }
}
