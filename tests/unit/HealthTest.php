<?php

declare(strict_types=1);

use CodeIgniter\Test\CIUnitTestCase;
use Config\App;

/**
 * @internal
 */
final class HealthTest extends CIUnitTestCase
{
    public function testIsDefinedAppPath(): void
    {
        $this->assertDirectoryExists(APPPATH);
    }

    public function testBaseUrlHasBeenSet(): void
    {
        $validation = service('validation');
        $baseUrl = (new App())->baseURL;

        $this->assertTrue(
            $validation->check($baseUrl, 'valid_url'),
            'baseURL "' . $baseUrl . '" in app/Config/App.php is not a valid URL',
        );
    }
}
