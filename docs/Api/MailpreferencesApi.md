# Exponential\Client\MailpreferencesApi

A person&#39;s e-mail preferences and consent: categories, frequencies, unsubscribe, a link by mail.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**mailpreferencesGet()**](MailpreferencesApi.md#mailpreferencesGet) | **GET** /mailpreferences/preferences | The person&#39;s mail categories with their state and frequency. |
| [**mailpreferencesRequestLink()**](MailpreferencesApi.md#mailpreferencesRequestLink) | **POST** /mailpreferences/link | Sends a link to the preferences to an address; the answer is the same for every address. |
| [**mailpreferencesSet()**](MailpreferencesApi.md#mailpreferencesSet) | **POST** /mailpreferences/preferences | Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail. |
| [**mailpreferencesUnsubscribeAll()**](MailpreferencesApi.md#mailpreferencesUnsubscribeAll) | **POST** /mailpreferences/unsubscribe | No optional mail any more: the master switch off and the address on the suppression list. |


## `mailpreferencesGet()`

```php
mailpreferencesGet($token, $if_none_match): \Exponential\Client\Model\MailpreferencesPreferences
```

The person's mail categories with their state and frequency.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MailpreferencesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$token = 'token_example'; // string | The token of a link from a mail, for a person who is not signed in.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->mailpreferencesGet($token, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MailpreferencesApi->mailpreferencesGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **token** | **string**| The token of a link from a mail, for a person who is not signed in. | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\MailpreferencesPreferences**](../Model/MailpreferencesPreferences.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mailpreferencesRequestLink()`

```php
mailpreferencesRequestLink($mailpreferences_request_link_request): \Exponential\Client\Model\MailpreferencesLink
```

Sends a link to the preferences to an address; the answer is the same for every address.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MailpreferencesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$mailpreferences_request_link_request = new \Exponential\Client\Model\MailpreferencesRequestLinkRequest(); // \Exponential\Client\Model\MailpreferencesRequestLinkRequest

try {
    $result = $apiInstance->mailpreferencesRequestLink($mailpreferences_request_link_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MailpreferencesApi->mailpreferencesRequestLink: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **mailpreferences_request_link_request** | [**\Exponential\Client\Model\MailpreferencesRequestLinkRequest**](../Model/MailpreferencesRequestLinkRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\MailpreferencesLink**](../Model/MailpreferencesLink.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mailpreferencesSet()`

```php
mailpreferencesSet($mailpreferences_set_request): \Exponential\Client\Model\MailpreferencesPreferences
```

Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MailpreferencesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$mailpreferences_set_request = new \Exponential\Client\Model\MailpreferencesSetRequest(); // \Exponential\Client\Model\MailpreferencesSetRequest

try {
    $result = $apiInstance->mailpreferencesSet($mailpreferences_set_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MailpreferencesApi->mailpreferencesSet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **mailpreferences_set_request** | [**\Exponential\Client\Model\MailpreferencesSetRequest**](../Model/MailpreferencesSetRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\MailpreferencesPreferences**](../Model/MailpreferencesPreferences.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mailpreferencesUnsubscribeAll()`

```php
mailpreferencesUnsubscribeAll($mailpreferences_unsubscribe_all_request): \Exponential\Client\Model\MailpreferencesPreferences
```

No optional mail any more: the master switch off and the address on the suppression list.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MailpreferencesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$mailpreferences_unsubscribe_all_request = new \Exponential\Client\Model\MailpreferencesUnsubscribeAllRequest(); // \Exponential\Client\Model\MailpreferencesUnsubscribeAllRequest

try {
    $result = $apiInstance->mailpreferencesUnsubscribeAll($mailpreferences_unsubscribe_all_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MailpreferencesApi->mailpreferencesUnsubscribeAll: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **mailpreferences_unsubscribe_all_request** | [**\Exponential\Client\Model\MailpreferencesUnsubscribeAllRequest**](../Model/MailpreferencesUnsubscribeAllRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\MailpreferencesPreferences**](../Model/MailpreferencesPreferences.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
