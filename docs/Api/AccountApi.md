# Exponential\Client\AccountApi

Self-service of the signed-in user: who am I, profile and picture, e-mail address, password, sessions, preferences, own API keys, data export and deletion.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**accountApiKeysCreate()**](AccountApi.md#accountApiKeysCreate) | **POST** /account/api-keys | Make an API key for the user; its token is answered once. Not with an API key. |
| [**accountApiKeysList()**](AccountApi.md#accountApiKeysList) | **GET** /account/api-keys | The user&#39;s own API keys, what a new one may have. |
| [**accountApiKeysRevoke()**](AccountApi.md#accountApiKeysRevoke) | **DELETE** /account/api-keys/{id} | Revoke one of the user&#39;s own API keys (also the one this request uses). |
| [**accountAvatarDelete()**](AccountApi.md#accountAvatarDelete) | **DELETE** /account/avatar | Remove the picture; published as a new version. |
| [**accountAvatarSet()**](AccountApi.md#accountAvatarSet) | **PUT** /account/avatar | A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version. |
| [**accountEmailChange()**](AccountApi.md#accountEmailChange) | **POST** /account/email | A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts. |
| [**accountGdprDeletionCancel()**](AccountApi.md#accountGdprDeletionCancel) | **DELETE** /account/gdpr/deletion | Cancel the deletion request before it is due. |
| [**accountGdprDeletionRequest()**](AccountApi.md#accountGdprDeletionRequest) | **POST** /account/gdpr/deletion | Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts. |
| [**accountGdprDeletionStatus()**](AccountApi.md#accountGdprDeletionStatus) | **GET** /account/gdpr/deletion | Whether the user asked to delete the account, and when it is due. |
| [**accountGdprExport()**](AccountApi.md#accountGdprExport) | **GET** /account/gdpr/export | The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password). |
| [**accountMe()**](AccountApi.md#accountMe) | **GET** /account/me | The user the request acts as: login, e-mail, name, groups, how it signed in. |
| [**accountPasswordChange()**](AccountApi.md#accountPasswordChange) | **POST** /account/password | Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key. |
| [**accountPreferencesGet()**](AccountApi.md#accountPreferencesGet) | **GET** /account/preferences | The preferences of the user that the site opens to the API. |
| [**accountPreferencesSet()**](AccountApi.md#accountPreferencesSet) | **PATCH** /account/preferences | Set one preference the site opens to the API. |
| [**accountProfileGet()**](AccountApi.md#accountProfileGet) | **GET** /account/profile | The fields of the user&#39;s own object that the API may answer, which of them may be changed, the picture. |
| [**accountProfileUpdate()**](AccountApi.md#accountProfileUpdate) | **PATCH** /account/profile | Change fields of the user&#39;s own object that the site opens (ProfileFieldList[]); published as a new version. |
| [**accountSessionsList()**](AccountApi.md#accountSessionsList) | **GET** /account/sessions | The user&#39;s signed-in sessions now, the current one first. |
| [**accountSessionsRevoke()**](AccountApi.md#accountSessionsRevoke) | **DELETE** /account/sessions/{id} | Ends one of the user&#39;s sessions. |
| [**accountSessionsRevokeOthers()**](AccountApi.md#accountSessionsRevokeOthers) | **POST** /account/sessions/revoke-others | Ends every session of the user but the one of this request. |


## `accountApiKeysCreate()`

```php
accountApiKeysCreate($account_api_keys_create_request): \Exponential\Client\Model\AccountNewApiKey
```

Make an API key for the user; its token is answered once. Not with an API key.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$account_api_keys_create_request = new \Exponential\Client\Model\AccountApiKeysCreateRequest(); // \Exponential\Client\Model\AccountApiKeysCreateRequest

try {
    $result = $apiInstance->accountApiKeysCreate($account_api_keys_create_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountApiKeysCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **account_api_keys_create_request** | [**\Exponential\Client\Model\AccountApiKeysCreateRequest**](../Model/AccountApiKeysCreateRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\AccountNewApiKey**](../Model/AccountNewApiKey.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountApiKeysList()`

```php
accountApiKeysList($if_none_match): \Exponential\Client\Model\AccountApiKeys
```

The user's own API keys, what a new one may have.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accountApiKeysList($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountApiKeysList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccountApiKeys**](../Model/AccountApiKeys.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountApiKeysRevoke()`

```php
accountApiKeysRevoke($id): \Exponential\Client\Model\AccountRevokedApiKey
```

Revoke one of the user's own API keys (also the one this request uses).

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->accountApiKeysRevoke($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountApiKeysRevoke: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\AccountRevokedApiKey**](../Model/AccountRevokedApiKey.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountAvatarDelete()`

```php
accountAvatarDelete(): \Exponential\Client\Model\AccountProfile
```

Remove the picture; published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->accountAvatarDelete();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountAvatarDelete: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\Exponential\Client\Model\AccountProfile**](../Model/AccountProfile.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountAvatarSet()`

```php
accountAvatarSet($account_avatar_set_request): \Exponential\Client\Model\AccountProfile
```

A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$account_avatar_set_request = new \Exponential\Client\Model\AccountAvatarSetRequest(); // \Exponential\Client\Model\AccountAvatarSetRequest

try {
    $result = $apiInstance->accountAvatarSet($account_avatar_set_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountAvatarSet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **account_avatar_set_request** | [**\Exponential\Client\Model\AccountAvatarSetRequest**](../Model/AccountAvatarSetRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\AccountProfile**](../Model/AccountProfile.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountEmailChange()`

```php
accountEmailChange($account_email_change_request): \Exponential\Client\Model\AccountEmailChange
```

A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$account_email_change_request = new \Exponential\Client\Model\AccountEmailChangeRequest(); // \Exponential\Client\Model\AccountEmailChangeRequest

try {
    $result = $apiInstance->accountEmailChange($account_email_change_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountEmailChange: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **account_email_change_request** | [**\Exponential\Client\Model\AccountEmailChangeRequest**](../Model/AccountEmailChangeRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\AccountEmailChange**](../Model/AccountEmailChange.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountGdprDeletionCancel()`

```php
accountGdprDeletionCancel(): \Exponential\Client\Model\AccountDeletion
```

Cancel the deletion request before it is due.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->accountGdprDeletionCancel();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountGdprDeletionCancel: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\Exponential\Client\Model\AccountDeletion**](../Model/AccountDeletion.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountGdprDeletionRequest()`

```php
accountGdprDeletionRequest($account_gdpr_deletion_request_request): \Exponential\Client\Model\AccountDeletion
```

Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$account_gdpr_deletion_request_request = new \Exponential\Client\Model\AccountGdprDeletionRequestRequest(); // \Exponential\Client\Model\AccountGdprDeletionRequestRequest

try {
    $result = $apiInstance->accountGdprDeletionRequest($account_gdpr_deletion_request_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountGdprDeletionRequest: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **account_gdpr_deletion_request_request** | [**\Exponential\Client\Model\AccountGdprDeletionRequestRequest**](../Model/AccountGdprDeletionRequestRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\AccountDeletion**](../Model/AccountDeletion.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountGdprDeletionStatus()`

```php
accountGdprDeletionStatus($if_none_match): \Exponential\Client\Model\AccountDeletion
```

Whether the user asked to delete the account, and when it is due.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accountGdprDeletionStatus($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountGdprDeletionStatus: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccountDeletion**](../Model/AccountDeletion.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountGdprExport()`

```php
accountGdprExport($if_none_match): \Exponential\Client\Model\AccountExport
```

The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accountGdprExport($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountGdprExport: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccountExport**](../Model/AccountExport.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountMe()`

```php
accountMe($if_none_match): \Exponential\Client\Model\AccountMe
```

The user the request acts as: login, e-mail, name, groups, how it signed in.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accountMe($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountMe: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccountMe**](../Model/AccountMe.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountPasswordChange()`

```php
accountPasswordChange($account_password_change_request): \Exponential\Client\Model\AccountPasswordChanged
```

Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$account_password_change_request = new \Exponential\Client\Model\AccountPasswordChangeRequest(); // \Exponential\Client\Model\AccountPasswordChangeRequest

try {
    $result = $apiInstance->accountPasswordChange($account_password_change_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountPasswordChange: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **account_password_change_request** | [**\Exponential\Client\Model\AccountPasswordChangeRequest**](../Model/AccountPasswordChangeRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\AccountPasswordChanged**](../Model/AccountPasswordChanged.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountPreferencesGet()`

```php
accountPreferencesGet($if_none_match): \Exponential\Client\Model\AccountPreferences
```

The preferences of the user that the site opens to the API.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accountPreferencesGet($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountPreferencesGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccountPreferences**](../Model/AccountPreferences.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountPreferencesSet()`

```php
accountPreferencesSet($account_preferences_set_request): \Exponential\Client\Model\AccountPreference
```

Set one preference the site opens to the API.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$account_preferences_set_request = new \Exponential\Client\Model\AccountPreferencesSetRequest(); // \Exponential\Client\Model\AccountPreferencesSetRequest

try {
    $result = $apiInstance->accountPreferencesSet($account_preferences_set_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountPreferencesSet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **account_preferences_set_request** | [**\Exponential\Client\Model\AccountPreferencesSetRequest**](../Model/AccountPreferencesSetRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\AccountPreference**](../Model/AccountPreference.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountProfileGet()`

```php
accountProfileGet($if_none_match): \Exponential\Client\Model\AccountProfile
```

The fields of the user's own object that the API may answer, which of them may be changed, the picture.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accountProfileGet($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountProfileGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccountProfile**](../Model/AccountProfile.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountProfileUpdate()`

```php
accountProfileUpdate($account_profile_update_request): \Exponential\Client\Model\AccountProfile
```

Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$account_profile_update_request = new \Exponential\Client\Model\AccountProfileUpdateRequest(); // \Exponential\Client\Model\AccountProfileUpdateRequest

try {
    $result = $apiInstance->accountProfileUpdate($account_profile_update_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountProfileUpdate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **account_profile_update_request** | [**\Exponential\Client\Model\AccountProfileUpdateRequest**](../Model/AccountProfileUpdateRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\AccountProfile**](../Model/AccountProfile.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountSessionsList()`

```php
accountSessionsList($if_none_match): \Exponential\Client\Model\AccountSessions
```

The user's signed-in sessions now, the current one first.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->accountSessionsList($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountSessionsList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\AccountSessions**](../Model/AccountSessions.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountSessionsRevoke()`

```php
accountSessionsRevoke($id): \Exponential\Client\Model\AccountRevokedSessions
```

Ends one of the user's sessions.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->accountSessionsRevoke($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountSessionsRevoke: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\AccountRevokedSessions**](../Model/AccountRevokedSessions.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `accountSessionsRevokeOthers()`

```php
accountSessionsRevokeOthers(): \Exponential\Client\Model\AccountRevokedSessions
```

Ends every session of the user but the one of this request.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\AccountApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->accountSessionsRevokeOthers();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling AccountApi->accountSessionsRevokeOthers: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\Exponential\Client\Model\AccountRevokedSessions**](../Model/AccountRevokedSessions.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
