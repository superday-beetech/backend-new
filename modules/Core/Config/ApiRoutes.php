<?php

declare(strict_types=1);

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */

// Explicit controller namespace: custom API routes are loaded in the router namespace.
$routes->get(
    'organization-settings/preview/(:num)',
    '\\Modules\\Core\\Controllers\\API\\V1\\OrganizationSettingsController::preview/$1'
);
