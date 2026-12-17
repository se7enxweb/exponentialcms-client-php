# Exponential\Client\AuditApi

The audit log: events filtered as in the console, one event, and the state of the hash chains.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**auditChains()**](AuditApi.md#auditChains) | **GET** /audit/chains | The state of the hash chain of each channel the requester may read. |
| [**auditEvent()**](AuditApi.md#auditEvent) | **GET** /audit/events/{id} | One audit event. |
| [**auditEvents()**](AuditApi.md#auditEvents) | **GET** /audit/events | Audit events, newest first, with the filters of the audit console. |


## `auditChains()`

```php
auditChains($if_none_match): \Exponential\Client\Model\AuditChains
```

The state of the hash chain of each channel the requester may read.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AuditApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->auditChains($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AuditApi->auditChains: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AuditChains**](../Model/AuditChains.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `auditEvent()`

```php
auditEvent($id, $if_none_match): \Exponential\Client\Model\AuditEvent
```

One audit event.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AuditApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->auditEvent($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AuditApi->auditEvent: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AuditEvent**](../Model/AuditEvent.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `auditEvents()`

```php
auditEvents($channel, $name, $user, $login, $object, $target, $result, $severity, $request, $from, $to, $q, $limit, $offset, $if_none_match): \Exponential\Client\Model\AuditEvents
```

Audit events, newest first, with the filters of the audit console.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AuditApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$channel = 'channel_example'; // string
$name = 'name_example'; // string
$user = 'user_example'; // string
$login = 'login_example'; // string
$object = 'object_example'; // string
$target = 'target_example'; // string
$result = 'result_example'; // string
$severity = 'severity_example'; // string
$request = 'request_example'; // string
$from = 'from_example'; // string
$to = 'to_example'; // string
$q = 'q_example'; // string
$limit = 50; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->auditEvents($channel, $name, $user, $login, $object, $target, $result, $severity, $request, $from, $to, $q, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AuditApi->auditEvents: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **channel** | **string**|  | [optional] |
| **name** | **string**|  | [optional] |
| **user** | **string**|  | [optional] |
| **login** | **string**|  | [optional] |
| **object** | **string**|  | [optional] |
| **target** | **string**|  | [optional] |
| **result** | **string**|  | [optional] |
| **severity** | **string**|  | [optional] |
| **request** | **string**|  | [optional] |
| **from** | **string**|  | [optional] |
| **to** | **string**|  | [optional] |
| **q** | **string**|  | [optional] |
| **limit** | **int**|  | [optional] [default to 50] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AuditEvents**](../Model/AuditEvents.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
