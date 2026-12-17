# Exponential\Client\CacheApi

Exponential&#39;s own HTTP caches: their state, and purging them by cache tag.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**cachePurge()**](CacheApi.md#cachePurge) | **POST** /cache/purge | Purges Exponential&#39;s HTTP caches by cache tags (or all); dryRun only reports what would be purged. |
| [**cacheStatus()**](CacheApi.md#cacheStatus) | **GET** /cache/status | The role-aware HTTP cache (hits, misses, stores) and the API&#39;s response cache. |


## `cachePurge()`

```php
cachePurge($cache_purge_request): \Exponential\Client\Model\CachePurge
```

Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.

Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CacheApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$cache_purge_request = new \Exponential\Client\Model\CachePurgeRequest(); // \Exponential\Client\Model\CachePurgeRequest

try {
    $result = $apiInstance->cachePurge($cache_purge_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CacheApi->cachePurge: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **cache_purge_request** | [**\Exponential\Client\Model\CachePurgeRequest**](../Model/CachePurgeRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\CachePurge**](../Model/CachePurge.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `cacheStatus()`

```php
cacheStatus($if_none_match): \Exponential\Client\Model\CacheStatus
```

The role-aware HTTP cache (hits, misses, stores) and the API's response cache.

Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CacheApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->cacheStatus($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CacheApi->cacheStatus: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CacheStatus**](../Model/CacheStatus.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
