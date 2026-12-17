# Exponential\Client\WebhooksApi

The webhooks of the installation: end points and their state, the delivery log, test pings, the event kinds.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**webhooksCreate()**](WebhooksApi.md#webhooksCreate) | **POST** /webhooks/endpoints | Adds an end point, kept in the database, as Setup &gt; GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again. |
| [**webhooksDelete()**](WebhooksApi.md#webhooksDelete) | **DELETE** /webhooks/endpoints/{name} | Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run. |
| [**webhooksDeliveries()**](WebhooksApi.md#webhooksDeliveries) | **GET** /webhooks/deliveries | The delivery log, newest first, by end point and result. |
| [**webhooksEventKinds()**](WebhooksApi.md#webhooksEventKinds) | **GET** /webhooks/event-kinds | Every event kind an end point can ask for: content, explicit, test and package kinds. |
| [**webhooksGet()**](WebhooksApi.md#webhooksGet) | **GET** /webhooks/endpoints/{name} | One webhook end point. |
| [**webhooksList()**](WebhooksApi.md#webhooksList) | **GET** /webhooks/endpoints | The webhook end points with their state, waiting and failed deliveries. |
| [**webhooksReplay()**](WebhooksApi.md#webhooksReplay) | **POST** /webhooks/deliveries/replay | Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient. |
| [**webhooksSecretRotate()**](WebhooksApi.md#webhooksSecretRotate) | **POST** /webhooks/endpoints/{name}/secret | Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it. |
| [**webhooksTest()**](WebhooksApi.md#webhooksTest) | **POST** /webhooks/endpoints/{name}/test | Send a signed ping to an end point now and answer what the receiver said. |
| [**webhooksUpdate()**](WebhooksApi.md#webhooksUpdate) | **PATCH** /webhooks/endpoints/{name} | Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it). |


## `webhooksCreate()`

```php
webhooksCreate($webhooks_create_request): \Exponential\Client\Model\WebhooksSaved
```

Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$webhooks_create_request = new \Exponential\Client\Model\WebhooksCreateRequest(); // \Exponential\Client\Model\WebhooksCreateRequest

try {
    $result = $apiInstance->webhooksCreate($webhooks_create_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhooks_create_request** | [**\Exponential\Client\Model\WebhooksCreateRequest**](../Model/WebhooksCreateRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\WebhooksSaved**](../Model/WebhooksSaved.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksDelete()`

```php
webhooksDelete($name): \Exponential\Client\Model\WebhooksDeleted
```

Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$name = 'name_example'; // string

try {
    $result = $apiInstance->webhooksDelete($name);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksDelete: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **name** | **string**|  | |

### Return type

[**\Exponential\Client\Model\WebhooksDeleted**](../Model/WebhooksDeleted.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksDeliveries()`

```php
webhooksDeliveries($endpoint, $result, $limit, $if_none_match): \Exponential\Client\Model\WebhooksDeliveries
```

The delivery log, newest first, by end point and result.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$endpoint = 'endpoint_example'; // string
$result = 'result_example'; // string
$limit = 50; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->webhooksDeliveries($endpoint, $result, $limit, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksDeliveries: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **endpoint** | **string**|  | [optional] |
| **result** | **string**|  | [optional] |
| **limit** | **int**|  | [optional] [default to 50] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WebhooksDeliveries**](../Model/WebhooksDeliveries.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksEventKinds()`

```php
webhooksEventKinds($if_none_match): \Exponential\Client\Model\WebhooksEventKinds
```

Every event kind an end point can ask for: content, explicit, test and package kinds.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->webhooksEventKinds($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksEventKinds: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WebhooksEventKinds**](../Model/WebhooksEventKinds.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksGet()`

```php
webhooksGet($name, $if_none_match): \Exponential\Client\Model\WebhooksEndpoint
```

One webhook end point.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$name = 'name_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->webhooksGet($name, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **name** | **string**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WebhooksEndpoint**](../Model/WebhooksEndpoint.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksList()`

```php
webhooksList($if_none_match): \Exponential\Client\Model\WebhooksEndpoints
```

The webhook end points with their state, waiting and failed deliveries.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->webhooksList($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WebhooksEndpoints**](../Model/WebhooksEndpoints.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksReplay()`

```php
webhooksReplay($webhooks_replay_request): \Exponential\Client\Model\WebhooksReplay
```

Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$webhooks_replay_request = new \Exponential\Client\Model\WebhooksReplayRequest(); // \Exponential\Client\Model\WebhooksReplayRequest

try {
    $result = $apiInstance->webhooksReplay($webhooks_replay_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksReplay: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webhooks_replay_request** | [**\Exponential\Client\Model\WebhooksReplayRequest**](../Model/WebhooksReplayRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\WebhooksReplay**](../Model/WebhooksReplay.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksSecretRotate()`

```php
webhooksSecretRotate($name, $webhooks_secret_rotate_request): \Exponential\Client\Model\WebhooksSecret
```

Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$name = 'name_example'; // string
$webhooks_secret_rotate_request = new \Exponential\Client\Model\WebhooksSecretRotateRequest(); // \Exponential\Client\Model\WebhooksSecretRotateRequest

try {
    $result = $apiInstance->webhooksSecretRotate($name, $webhooks_secret_rotate_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksSecretRotate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **name** | **string**|  | |
| **webhooks_secret_rotate_request** | [**\Exponential\Client\Model\WebhooksSecretRotateRequest**](../Model/WebhooksSecretRotateRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\WebhooksSecret**](../Model/WebhooksSecret.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksTest()`

```php
webhooksTest($name): \Exponential\Client\Model\WebhooksTestResult
```

Send a signed ping to an end point now and answer what the receiver said.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$name = 'name_example'; // string

try {
    $result = $apiInstance->webhooksTest($name);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksTest: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **name** | **string**|  | |

### Return type

[**\Exponential\Client\Model\WebhooksTestResult**](../Model/WebhooksTestResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `webhooksUpdate()`

```php
webhooksUpdate($name, $webhooks_update_request): \Exponential\Client\Model\WebhooksSaved
```

Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WebhooksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$name = 'name_example'; // string
$webhooks_update_request = new \Exponential\Client\Model\WebhooksUpdateRequest(); // \Exponential\Client\Model\WebhooksUpdateRequest

try {
    $result = $apiInstance->webhooksUpdate($name, $webhooks_update_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WebhooksApi->webhooksUpdate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **name** | **string**|  | |
| **webhooks_update_request** | [**\Exponential\Client\Model\WebhooksUpdateRequest**](../Model/WebhooksUpdateRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\WebhooksSaved**](../Model/WebhooksSaved.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
