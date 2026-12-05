<?php

declare(strict_types=1);

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */

// Static route must be loaded before the Core API wildcard router.
$routes->get(
    'organization-settings/preview/(:num)',
    'OrganizationSettingsController::preview/$1'
);
