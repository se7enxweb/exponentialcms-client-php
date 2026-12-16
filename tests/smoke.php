<?php
// The client against tests/mock_server.py: php tests/smoke.php (after composer install)
require __DIR__ . "/../vendor/autoload.php";

$config = Exponential\Client\Configuration::getDefaultConfiguration()->setHost("http://127.0.0.1:8765/api/content/v1");
$api = new Exponential\Client\Api\ContractApi(new GuzzleHttp\Client(), $config);
$version = $api->getVersion();
if ($version->getApi() !== 1 || $version->getKernel() !== "6.0.15stable") {
    fwrite(STDERR, "FAIL getVersion answered " . $version . "\n");
    exit(1);
}
echo "PASS getVersion: API v", $version->getApi(), ", kernel ", $version->getKernel(), ", schema ", $version->getSchemaHash(), "\n";
