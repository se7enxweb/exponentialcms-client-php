# Exponential\Client\ExportApi

Content as PDF: a background job of the kernel&#39;s PDF export, handed out as a signed download.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**exportPdf()**](ExportApi.md#exportPdf) | **POST** /export/pdf | Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it. |
| [**exportPdfDownload()**](ExportApi.md#exportPdfDownload) | **GET** /export/pdf/{id}/download | A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs. |
| [**exportPdfJob()**](ExportApi.md#exportPdfJob) | **GET** /export/pdf/{id} | A PDF job: its state and progress. |


## `exportPdf()`

```php
exportPdf($export_pdf_request): \Exponential\Client\Model\ExportPdfStart
```

Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ExportApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$export_pdf_request = new \Exponential\Client\Model\ExportPdfRequest(); // \Exponential\Client\Model\ExportPdfRequest

try {
    $result = $apiInstance->exportPdf($export_pdf_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ExportApi->exportPdf: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **export_pdf_request** | [**\Exponential\Client\Model\ExportPdfRequest**](../Model/ExportPdfRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\ExportPdfStart**](../Model/ExportPdfStart.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `exportPdfDownload()`

```php
exportPdfDownload($id, $if_none_match): \Exponential\Client\Model\ExportPdfDownload
```

A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ExportApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->exportPdfDownload($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ExportApi->exportPdfDownload: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ExportPdfDownload**](../Model/ExportPdfDownload.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `exportPdfJob()`

```php
exportPdfJob($id, $if_none_match): \Exponential\Client\Model\ExportPdfJob
```

A PDF job: its state and progress.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ExportApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->exportPdfJob($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ExportApi->exportPdfJob: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ExportPdfJob**](../Model/ExportPdfJob.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
