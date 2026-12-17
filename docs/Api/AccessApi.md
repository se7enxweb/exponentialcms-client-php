# Exponential\Client\AccessApi

What the requester may do: per node, and per module function.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**accessCapabilities()**](AccessApi.md#accessCapabilities) | **GET** /access/capabilities | What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages). |
| [**accessCheck()**](AccessApi.md#accessCheck) | **GET** /access/check | Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no. |


## `accessCapabilities()`

```php
accessCapabilities($node_ids, $if_none_match): \Exponential\Client\Model\AccessCapabilities
```

What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages).

Optional: part of the feature set access; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccessApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_ids = array(56); // int[]
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accessCapabilities($node_ids, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccessApi->accessCapabilities: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_ids** | [**int[]**](../Model/int.md)|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccessCapabilities**](../Model/AccessCapabilities.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accessCheck()`

```php
accessCheck($functions, $if_none_match): \Exponential\Client\Model\AccessChecks
```

Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no.

Optional: part of the feature set access; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccessApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$functions = array('functions_example'); // string[] | module/function pairs.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accessCheck($functions, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccessApi->accessCheck: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **functions** | [**string[]**](../Model/string.md)| module/function pairs. | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccessChecks**](../Model/AccessChecks.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
