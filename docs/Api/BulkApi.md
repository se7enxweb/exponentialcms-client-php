# Exponential\Client\BulkApi

Bulk content operations as background jobs: plan, start, follow and cancel.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**bulkContentJobTypes()**](BulkApi.md#bulkContentJobTypes) | **GET** /bulk/content-job-types | The content job types the API may start, with their parameters. |
| [**bulkContentJobsCancel()**](BulkApi.md#bulkContentJobsCancel) | **POST** /bulk/content-jobs/{id}/cancel | Cancels a content job: a queued or failed one at once, a running one after its current batch. |
| [**bulkContentJobsDownload()**](BulkApi.md#bulkContentJobsDownload) | **GET** /bulk/content-jobs/{id}/download | A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs. |
| [**bulkContentJobsGet()**](BulkApi.md#bulkContentJobsGet) | **GET** /bulk/content-jobs/{id} | One content job with its progress and result. |
| [**bulkContentJobsList()**](BulkApi.md#bulkContentJobsList) | **GET** /bulk/content-jobs | Content jobs, newest first: the requester&#39;s own, or everybody&#39;s with content/jobs. |
| [**bulkContentJobsStart()**](BulkApi.md#bulkContentJobsStart) | **POST** /bulk/content-jobs | Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker. |


## `bulkContentJobTypes()`

```php
bulkContentJobTypes($if_none_match): \Exponential\Client\Model\BulkContentJobTypes
```

The content job types the API may start, with their parameters.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BulkApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->bulkContentJobTypes($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BulkApi->bulkContentJobTypes: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\BulkContentJobTypes**](../Model/BulkContentJobTypes.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `bulkContentJobsCancel()`

```php
bulkContentJobsCancel($id): \Exponential\Client\Model\BulkContentJob
```

Cancels a content job: a queued or failed one at once, a running one after its current batch.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BulkApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string

try {
    $result = $apiInstance->bulkContentJobsCancel($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BulkApi->bulkContentJobsCancel: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |

### Return type

[**\Exponential\Client\Model\BulkContentJob**](../Model/BulkContentJob.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `bulkContentJobsDownload()`

```php
bulkContentJobsDownload($id, $if_none_match): \Exponential\Client\Model\BulkContentJobDownload
```

A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BulkApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->bulkContentJobsDownload($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BulkApi->bulkContentJobsDownload: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\BulkContentJobDownload**](../Model/BulkContentJobDownload.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `bulkContentJobsGet()`

```php
bulkContentJobsGet($id, $if_none_match): \Exponential\Client\Model\BulkContentJob
```

One content job with its progress and result.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BulkApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->bulkContentJobsGet($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BulkApi->bulkContentJobsGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\BulkContentJob**](../Model/BulkContentJob.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `bulkContentJobsList()`

```php
bulkContentJobsList($state, $all, $limit, $offset, $if_none_match): \Exponential\Client\Model\BulkContentJobPage
```

Content jobs, newest first: the requester's own, or everybody's with content/jobs.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BulkApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$state = 'all'; // string
$all = false; // bool | Everybody's jobs (content/jobs).
$limit = 20; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->bulkContentJobsList($state, $all, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BulkApi->bulkContentJobsList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **state** | **string**|  | [optional] [default to &#39;all&#39;] |
| **all** | **bool**| Everybody&#39;s jobs (content/jobs). | [optional] [default to false] |
| **limit** | **int**|  | [optional] [default to 20] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\BulkContentJobPage**](../Model/BulkContentJobPage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `bulkContentJobsStart()`

```php
bulkContentJobsStart($bulk_content_jobs_start_request): \Exponential\Client\Model\BulkContentJobStart
```

Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BulkApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$bulk_content_jobs_start_request = new \Exponential\Client\Model\BulkContentJobsStartRequest(); // \Exponential\Client\Model\BulkContentJobsStartRequest

try {
    $result = $apiInstance->bulkContentJobsStart($bulk_content_jobs_start_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BulkApi->bulkContentJobsStart: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **bulk_content_jobs_start_request** | [**\Exponential\Client\Model\BulkContentJobsStartRequest**](../Model/BulkContentJobsStartRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\BulkContentJobStart**](../Model/BulkContentJobStart.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
