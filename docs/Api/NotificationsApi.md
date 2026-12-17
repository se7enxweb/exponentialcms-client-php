# Exponential\Client\NotificationsApi

The requester&#39;s user notifications: list, unread count, read and unread, dismiss, the types.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**notificationsDismiss()**](NotificationsApi.md#notificationsDismiss) | **DELETE** /notifications/notifications/{id} | Removes a notification of the requester. |
| [**notificationsGet()**](NotificationsApi.md#notificationsGet) | **GET** /notifications/notifications/{id} | One notification of the requester. |
| [**notificationsList()**](NotificationsApi.md#notificationsList) | **GET** /notifications/notifications | The requester&#39;s notifications, newest first. |
| [**notificationsMarkAllRead()**](NotificationsApi.md#notificationsMarkAllRead) | **POST** /notifications/read-all | Marks every unread notification of the requester read, optionally of one type or source. |
| [**notificationsMarkRead()**](NotificationsApi.md#notificationsMarkRead) | **POST** /notifications/notifications/{id}/read | Marks a notification read (or, with read false, unread again). |
| [**notificationsPreferences()**](NotificationsApi.md#notificationsPreferences) | **GET** /notifications/preferences | The requester&#39;s own channels per notification type: which channels the site sends each type to and which are on. |
| [**notificationsPreferencesSet()**](NotificationsApi.md#notificationsPreferencesSet) | **PUT** /notifications/preferences | Switches a channel of a notification type on or off for the requester&#39;s own account; never the system channel, never a channel the site does not send the type to. |
| [**notificationsTypes()**](NotificationsApi.md#notificationsTypes) | **GET** /notifications/types | The notification types of the installation and the channels each goes to here. |
| [**notificationsUnreadCount()**](NotificationsApi.md#notificationsUnreadCount) | **GET** /notifications/unread-count | How many notifications of the requester are unread. |


## `notificationsDismiss()`

```php
notificationsDismiss($id): \Exponential\Client\Model\NotificationsChanged
```

Removes a notification of the requester.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->notificationsDismiss($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsDismiss: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\NotificationsChanged**](../Model/NotificationsChanged.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `notificationsGet()`

```php
notificationsGet($id, $if_none_match): \Exponential\Client\Model\NotificationsNotification
```

One notification of the requester.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->notificationsGet($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\NotificationsNotification**](../Model/NotificationsNotification.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `notificationsList()`

```php
notificationsList($type, $source, $state, $from, $to, $limit, $offset, $if_none_match): \Exponential\Client\Model\NotificationsPage
```

The requester's notifications, newest first.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$type = 'type_example'; // string | A notification type, <source>.<event> (search.saved_matched ...).
$source = 'source_example'; // string
$state = 'all'; // string
$from = 'from_example'; // string | A day (YYYY-MM-DD), inclusive.
$to = 'to_example'; // string | A day (YYYY-MM-DD), inclusive.
$limit = 20; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->notificationsList($type, $source, $state, $from, $to, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **type** | **string**| A notification type, &lt;source&gt;.&lt;event&gt; (search.saved_matched ...). | [optional] |
| **source** | **string**|  | [optional] |
| **state** | **string**|  | [optional] [default to &#39;all&#39;] |
| **from** | **string**| A day (YYYY-MM-DD), inclusive. | [optional] |
| **to** | **string**| A day (YYYY-MM-DD), inclusive. | [optional] |
| **limit** | **int**|  | [optional] [default to 20] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\NotificationsPage**](../Model/NotificationsPage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `notificationsMarkAllRead()`

```php
notificationsMarkAllRead($notifications_mark_all_read_request): \Exponential\Client\Model\NotificationsChanged
```

Marks every unread notification of the requester read, optionally of one type or source.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$notifications_mark_all_read_request = new \Exponential\Client\Model\NotificationsMarkAllReadRequest(); // \Exponential\Client\Model\NotificationsMarkAllReadRequest

try {
    $result = $apiInstance->notificationsMarkAllRead($notifications_mark_all_read_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsMarkAllRead: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **notifications_mark_all_read_request** | [**\Exponential\Client\Model\NotificationsMarkAllReadRequest**](../Model/NotificationsMarkAllReadRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\NotificationsChanged**](../Model/NotificationsChanged.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `notificationsMarkRead()`

```php
notificationsMarkRead($id, $notifications_mark_read_request): \Exponential\Client\Model\NotificationsNotification
```

Marks a notification read (or, with read false, unread again).

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$notifications_mark_read_request = new \Exponential\Client\Model\NotificationsMarkReadRequest(); // \Exponential\Client\Model\NotificationsMarkReadRequest

try {
    $result = $apiInstance->notificationsMarkRead($id, $notifications_mark_read_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsMarkRead: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **notifications_mark_read_request** | [**\Exponential\Client\Model\NotificationsMarkReadRequest**](../Model/NotificationsMarkReadRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\NotificationsNotification**](../Model/NotificationsNotification.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `notificationsPreferences()`

```php
notificationsPreferences($if_none_match): \Exponential\Client\Model\NotificationsPreferences
```

The requester's own channels per notification type: which channels the site sends each type to and which are on.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->notificationsPreferences($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsPreferences: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\NotificationsPreferences**](../Model/NotificationsPreferences.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `notificationsPreferencesSet()`

```php
notificationsPreferencesSet($notifications_preferences_set_request): \Exponential\Client\Model\NotificationsTypePreference
```

Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$notifications_preferences_set_request = new \Exponential\Client\Model\NotificationsPreferencesSetRequest(); // \Exponential\Client\Model\NotificationsPreferencesSetRequest

try {
    $result = $apiInstance->notificationsPreferencesSet($notifications_preferences_set_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsPreferencesSet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **notifications_preferences_set_request** | [**\Exponential\Client\Model\NotificationsPreferencesSetRequest**](../Model/NotificationsPreferencesSetRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\NotificationsTypePreference**](../Model/NotificationsTypePreference.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `notificationsTypes()`

```php
notificationsTypes($if_none_match): \Exponential\Client\Model\NotificationsTypes
```

The notification types of the installation and the channels each goes to here.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->notificationsTypes($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsTypes: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\NotificationsTypes**](../Model/NotificationsTypes.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `notificationsUnreadCount()`

```php
notificationsUnreadCount($if_none_match): \Exponential\Client\Model\NotificationsCount
```

How many notifications of the requester are unread.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NotificationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->notificationsUnreadCount($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NotificationsApi->notificationsUnreadCount: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\NotificationsCount**](../Model/NotificationsCount.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
