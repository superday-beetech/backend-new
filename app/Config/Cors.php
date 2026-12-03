<?php

namespace Config;

use CodeIgniter\Config\BaseConfig;

/**
 * Cross-Origin Resource Sharing (CORS) Configuration
 *
 * @see https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS
 */
class Cors extends BaseConfig
{
    // app/Config/Cors.php
    public function __construct()
    {
        parent::__construct();
        $env = env('cors.allowedOrigins');

        if ($env === null || trim($env) === '') {
            if (ENVIRONMENT === 'production') {
                throw new \RuntimeException(
                    'cors.allowedOrigins wajib di-set di .env untuk production'
                );
            }
            $env = 'http://localhost:5173,http://127.0.0.1:5173,https://cakra.test';
        }
        $origins = array_values(array_filter(array_map('trim', explode(',', $env)), static function (string $o): bool {
            // Hanya origin valid: scheme://host[:port], tanpa path/trailing slash
            return preg_match('#^https?://[a-z0-9.\-]+(:\d+)?$#i', $o) === 1;
        }));
        $this->default['allowedOrigins'] = $origins;
        if ($origins === [] || count($origins) !== count(array_filter(array_map('trim', explode(',', $env))))) {
            log_message(
                'critical',
                '[CORS] Sebagian atau seluruh cors.allowedOrigins tidak valid dan diabaikan. '
                . 'Format: scheme://host[:port] tanpa path/garis miring akhir. Nilai: ' . $env
            );
        }
        $this->default['allowedOriginsPatterns'] = [];

        $this->default['supportsCredentials'] = true;

        $this->default['allowedHeaders'] = [
            'Content-Type',
            'Accept',
            'Authorization',
            'X-Organization-Id',
            'X-Organization-Unit-Id',
            'X-Request-ID',
            'X-Requested-With',
            'X-CSRF-TOKEN',
            'Idempotency-Key',
        ];

        $this->default['exposedHeaders'] = [
            'X-Request-ID',
            'Retry-After',
        ];

        $this->default['allowedMethods'] = [
            'GET',
            'POST',
            'PUT',
            'PATCH',
            'DELETE',
            'OPTIONS',
            'HEAD',
        ];

        $this->default['maxAge'] = 7200;
    }

    /**
     * The default CORS configuration.
     *
     * @var array{
     *      allowedOrigins: list<string>,
     *      allowedOriginsPatterns: list<string>,
     *      supportsCredentials: bool,
     *      allowedHeaders: list<string>,
     *      exposedHeaders: list<string>,
     *      allowedMethods: list<string>,
     *      maxAge: int,
     *  }
     */
    public array $default = [
        /**
         * Origins for the `Access-Control-Allow-Origin` header.
         *
         * @see https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Access-Control-Allow-Origin
         *
         * E.g.:
         *   - ['http://localhost:8080']
         *   - ['https://www.example.com']
         */
        'allowedOrigins' => [],

        /**
         * Origin regex patterns for the `Access-Control-Allow-Origin` header.
         *
         * @see https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Access-Control-Allow-Origin
         *
         * NOTE: A pattern specified here is part of a regular expression. It will
         *       be actually `#\A<pattern>\z#`.
         *
         * E.g.:
         *   - ['https://\w+\.example\.com']
         */
        'allowedOriginsPatterns' => [],

        /**
         * Weather to send the `Access-Control-Allow-Credentials` header.
         *
         * The Access-Control-Allow-Credentials response header tells browsers whether
         * the server allows cross-origin HTTP requests to include credentials.
         *
         * @see https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Access-Control-Allow-Credentials
         */
        'supportsCredentials' => false,

        /**
         * Set headers to allow.
         *
         * The Access-Control-Allow-Headers response header is used in response to
         * a preflight request which includes the Access-Control-Request-Headers to
         * indicate which HTTP headers can be used during the actual request.
         *
         * @see https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Access-Control-Allow-Headers
         */
        'allowedHeaders' => [],

        /**
         * Set headers to expose.
         *
         * The Access-Control-Expose-Headers response header allows a server to
         * indicate which response headers should be made available to scripts running
         * in the browser, in response to a cross-origin request.
         *
         * @see https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Access-Control-Expose-Headers
         */
        'exposedHeaders' => [],

        /**
         * Set methods to allow.
         *
         * The Access-Control-Allow-Methods response header specifies one or more
         * methods allowed when accessing a resource in response to a preflight
         * request.
         *
         * E.g.:
         *   - ['GET', 'POST', 'PUT', 'DELETE']
         *
         * @see https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Access-Control-Allow-Methods
         */
        'allowedMethods' => [],

        /**
         * Set how many seconds the results of a preflight request can be cached.
         *
         * @see https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Access-Control-Max-Age
         */
        'maxAge' => 7200,
    ];
}
