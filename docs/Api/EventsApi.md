# Exponential\Client\EventsApi

The event journal as a paged feed: what changed after a cursor, as the requester may read it.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**eventsFeed()**](EventsApi.md#eventsFeed) | **GET** /events/feed | The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end. |
| [**eventsKinds()**](EventsApi.md#eventsKinds) | **GET** /events/kinds | The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages. |


## `eventsFeed()`

```php
eventsFeed($after, $events, $classes, $subtree_id, $limit, $if_none_match): \Exponential\Client\Model\EventsFeed
```

The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.

Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EventsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$after = 'after_example'; // string | The position of an earlier answer.
$events = array('events_example'); // string[] | The kinds; none: the content kinds. Explicit and package kinds only by name.
$classes = array('classes_example'); // string[]
$subtree_id = 56; // int | Only content at or below this node.
$limit = 50; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->eventsFeed($after, $events, $classes, $subtree_id, $limit, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EventsApi->eventsFeed: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **after** | **string**| The position of an earlier answer. | [optional] |
| **events** | [**string[]**](../Model/string.md)| The kinds; none: the content kinds. Explicit and package kinds only by name. | [optional] |
| **classes** | [**string[]**](../Model/string.md)|  | [optional] |
| **subtree_id** | **int**| Only content at or below this node. | [optional] |
| **limit** | **int**|  | [optional] [default to 50] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EventsFeed**](../Model/EventsFeed.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `eventsKinds()`

```php
eventsKinds($if_none_match): \Exponential\Client\Model\EventsKinds
```

The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.

Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EventsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->eventsKinds($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EventsApi->eventsKinds: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EventsKinds**](../Model/EventsKinds.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
