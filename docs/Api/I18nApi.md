# Exponential\Client\I18nApi

The languages of content: the fallback order of a siteaccess, the translations of an item, translation coverage.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**i18nCoverage()**](I18nApi.md#i18nCoverage) | **GET** /i18n/coverage | How many content items of a subtree are translated, per language. |
| [**i18nLanguages()**](I18nApi.md#i18nLanguages) | **GET** /i18n/languages | The languages of the siteaccess in fallback order, and every content language. |
| [**i18nStatus()**](I18nApi.md#i18nStatus) | **GET** /i18n/status/{contentId} | The translations of a content item: present, outdated against the main language, missing. |


## `i18nCoverage()`

```php
i18nCoverage($subtree, $all, $if_none_match): \Exponential\Client\Model\I18nCoverage
```

How many content items of a subtree are translated, per language.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\I18nApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$subtree = 2; // int | A node id (default 2, the content root).
$all = True; // bool | Every content language, not only those of the siteaccess.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->i18nCoverage($subtree, $all, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling I18nApi->i18nCoverage: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **subtree** | **int**| A node id (default 2, the content root). | [optional] [default to 2] |
| **all** | **bool**| Every content language, not only those of the siteaccess. | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\I18nCoverage**](../Model/I18nCoverage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `i18nLanguages()`

```php
i18nLanguages($if_none_match): \Exponential\Client\Model\I18nLanguages
```

The languages of the siteaccess in fallback order, and every content language.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\I18nApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->i18nLanguages($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling I18nApi->i18nLanguages: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\I18nLanguages**](../Model/I18nLanguages.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `i18nStatus()`

```php
i18nStatus($content_id, $if_none_match): \Exponential\Client\Model\I18nStatus
```

The translations of a content item: present, outdated against the main language, missing.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\I18nApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$content_id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->i18nStatus($content_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling I18nApi->i18nStatus: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **content_id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\I18nStatus**](../Model/I18nStatus.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
