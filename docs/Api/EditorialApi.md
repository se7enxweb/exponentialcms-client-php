# Exponential\Client\EditorialApi

Versions, drafts, differences, the schedule, the collaboration inbox and approvals; content, translations and locations changed as the GraphQL mutations change them.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**editorialApprovalApprove()**](EditorialApi.md#editorialApprovalApprove) | **POST** /editorial/approvals/{itemId}/approve | Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob). |
| [**editorialApprovalComment()**](EditorialApi.md#editorialApprovalComment) | **POST** /editorial/approvals/{itemId}/comments | Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page). |
| [**editorialApprovalReject()**](EditorialApi.md#editorialApprovalReject) | **POST** /editorial/approvals/{itemId}/reject | Rejects a waiting approval as one of its approvers. |
| [**editorialCapabilities()**](EditorialApi.md#editorialCapabilities) | **GET** /editorial/capabilities | What a client needs to know before it edits: settings, upload limit, languages. |
| [**editorialContentCreate()**](EditorialApi.md#editorialContentCreate) | **POST** /editorial/content | Creates content below a location (GraphQL createContent), a draft unless publish is true. |
| [**editorialDiff()**](EditorialApi.md#editorialDiff) | **GET** /editorial/objects/{objectId}/diff | The field-wise difference of two versions of an object. |
| [**editorialDraftsCreate()**](EditorialApi.md#editorialDraftsCreate) | **POST** /editorial/objects/{objectId}/drafts | Creates a draft of an object, from the current or a given version, in a language. |
| [**editorialDraftsDiscard()**](EditorialApi.md#editorialDraftsDiscard) | **POST** /editorial/objects/{objectId}/versions/{version}/discard | Discards a draft the requester may remove. |
| [**editorialDraftsForm()**](EditorialApi.md#editorialDraftsForm) | **GET** /editorial/objects/{objectId}/versions/{version}/form | What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session&#39;s form token. The form posts to content/edit. |
| [**editorialDraftsPublish()**](EditorialApi.md#editorialDraftsPublish) | **POST** /editorial/objects/{objectId}/versions/{version}/publish | Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply). |
| [**editorialDraftsUpdate()**](EditorialApi.md#editorialDraftsUpdate) | **PATCH** /editorial/objects/{objectId}/versions/{version} | Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft). |
| [**editorialEditing()**](EditorialApi.md#editorialEditing) | **GET** /editorial/objects/{objectId}/editing | Who is editing an object: its drafts changed in the last hour, by version, language and author id. |
| [**editorialInbox()**](EditorialApi.md#editorialInbox) | **GET** /editorial/inbox | The collaboration inbox of the requester: approvals and other items, newest first. |
| [**editorialLocationAdd()**](EditorialApi.md#editorialLocationAdd) | **POST** /editorial/objects/{objectId}/locations | Places content at one more location (GraphQL addLocation). |
| [**editorialLocationHide()**](EditorialApi.md#editorialLocationHide) | **POST** /editorial/locations/{nodeId}/hide | Hides a location and what is below it (GraphQL hideContent). |
| [**editorialLocationMove()**](EditorialApi.md#editorialLocationMove) | **POST** /editorial/locations/{nodeId}/move | Moves a location below another (GraphQL moveContent). |
| [**editorialLocationRemove()**](EditorialApi.md#editorialLocationRemove) | **DELETE** /editorial/locations/{nodeId} | Removes a location, to the trash by default (GraphQL deleteContent). |
| [**editorialLocationReveal()**](EditorialApi.md#editorialLocationReveal) | **POST** /editorial/locations/{nodeId}/reveal | Reveals a hidden location (GraphQL revealContent). |
| [**editorialLockAcquire()**](EditorialApi.md#editorialLockAcquire) | **POST** /editorial/objects/{objectId}/lock | Takes the edit lock of an object in a language, or extends one&#39;s own; 409 locked while another user holds it. |
| [**editorialLockForceRelease()**](EditorialApi.md#editorialLockForceRelease) | **POST** /editorial/objects/{objectId}/lock/force-release | Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store. |
| [**editorialLockGet()**](EditorialApi.md#editorialLockGet) | **GET** /editorial/objects/{objectId}/lock | Who holds an object in a language for editing, since when and until when. |
| [**editorialLockRelease()**](EditorialApi.md#editorialLockRelease) | **POST** /editorial/objects/{objectId}/lock/release | Gives back one&#39;s own edit lock of an object in a language. |
| [**editorialMyDrafts()**](EditorialApi.md#editorialMyDrafts) | **GET** /editorial/my-drafts | The drafts of the requester, newest first (content/draft). |
| [**editorialPreviewToken()**](EditorialApi.md#editorialPreviewToken) | **POST** /editorial/objects/{objectId}/versions/{version}/preview-token | A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken). |
| [**editorialSchedule()**](EditorialApi.md#editorialSchedule) | **GET** /editorial/objects/{objectId}/schedule | When an object is to be published and taken down, and whether its class can be scheduled. |
| [**editorialScheduleSet()**](EditorialApi.md#editorialScheduleSet) | **POST** /editorial/objects/{objectId}/versions/{version}/schedule | Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked. |
| [**editorialTranslationAdd()**](EditorialApi.md#editorialTranslationAdd) | **POST** /editorial/objects/{objectId}/translations/{language} | Adds a translation copied from the main language, with these fields (GraphQL translateContent). |
| [**editorialTranslationRemove()**](EditorialApi.md#editorialTranslationRemove) | **DELETE** /editorial/objects/{objectId}/translations/{language} | Removes a translation (content/removetranslation); never the main or the last language. |
| [**editorialVersion()**](EditorialApi.md#editorialVersion) | **GET** /editorial/objects/{objectId}/versions/{version} | One version of an object. |
| [**editorialVersions()**](EditorialApi.md#editorialVersions) | **GET** /editorial/objects/{objectId}/versions | The versions of an object the requester may read, newest first. |


## `editorialApprovalApprove()`

```php
editorialApprovalApprove($item_id, $editorial_approval_approve_request): \Exponential\Client\Model\EditorialInboxItem
```

Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$item_id = 56; // int
$editorial_approval_approve_request = new \Exponential\Client\Model\EditorialApprovalApproveRequest(); // \Exponential\Client\Model\EditorialApprovalApproveRequest

try {
    $result = $apiInstance->editorialApprovalApprove($item_id, $editorial_approval_approve_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialApprovalApprove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **item_id** | **int**|  | |
| **editorial_approval_approve_request** | [**\Exponential\Client\Model\EditorialApprovalApproveRequest**](../Model/EditorialApprovalApproveRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialInboxItem**](../Model/EditorialInboxItem.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialApprovalComment()`

```php
editorialApprovalComment($item_id, $editorial_approval_comment_request): \Exponential\Client\Model\EditorialInboxItem
```

Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$item_id = 56; // int
$editorial_approval_comment_request = new \Exponential\Client\Model\EditorialApprovalCommentRequest(); // \Exponential\Client\Model\EditorialApprovalCommentRequest

try {
    $result = $apiInstance->editorialApprovalComment($item_id, $editorial_approval_comment_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialApprovalComment: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **item_id** | **int**|  | |
| **editorial_approval_comment_request** | [**\Exponential\Client\Model\EditorialApprovalCommentRequest**](../Model/EditorialApprovalCommentRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\EditorialInboxItem**](../Model/EditorialInboxItem.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialApprovalReject()`

```php
editorialApprovalReject($item_id, $editorial_approval_reject_request): \Exponential\Client\Model\EditorialInboxItem
```

Rejects a waiting approval as one of its approvers.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$item_id = 56; // int
$editorial_approval_reject_request = new \Exponential\Client\Model\EditorialApprovalRejectRequest(); // \Exponential\Client\Model\EditorialApprovalRejectRequest

try {
    $result = $apiInstance->editorialApprovalReject($item_id, $editorial_approval_reject_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialApprovalReject: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **item_id** | **int**|  | |
| **editorial_approval_reject_request** | [**\Exponential\Client\Model\EditorialApprovalRejectRequest**](../Model/EditorialApprovalRejectRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialInboxItem**](../Model/EditorialInboxItem.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialCapabilities()`

```php
editorialCapabilities($if_none_match): \Exponential\Client\Model\EditorialCapabilities
```

What a client needs to know before it edits: settings, upload limit, languages.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialCapabilities($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialCapabilities: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialCapabilities**](../Model/EditorialCapabilities.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialContentCreate()`

```php
editorialContentCreate($editorial_content_create_request): \Exponential\Client\Model\EditorialContentResult
```

Creates content below a location (GraphQL createContent), a draft unless publish is true.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$editorial_content_create_request = new \Exponential\Client\Model\EditorialContentCreateRequest(); // \Exponential\Client\Model\EditorialContentCreateRequest

try {
    $result = $apiInstance->editorialContentCreate($editorial_content_create_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialContentCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **editorial_content_create_request** | [**\Exponential\Client\Model\EditorialContentCreateRequest**](../Model/EditorialContentCreateRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\EditorialContentResult**](../Model/EditorialContentResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialDiff()`

```php
editorialDiff($object_id, $from, $to, $language, $if_none_match): \Exponential\Client\Model\EditorialDiff
```

The field-wise difference of two versions of an object.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$from = 56; // int
$to = 56; // int | Default: the current version.
$language = 'language_example'; // string | Default: the object's main language.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialDiff($object_id, $from, $to, $language, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialDiff: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **from** | **int**|  | |
| **to** | **int**| Default: the current version. | [optional] |
| **language** | **string**| Default: the object&#39;s main language. | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialDiff**](../Model/EditorialDiff.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialDraftsCreate()`

```php
editorialDraftsCreate($object_id, $if_match, $editorial_drafts_create_request): \Exponential\Client\Model\EditorialVersion
```

Creates a draft of an object, from the current or a given version, in a language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$if_match = 'if_match_example'; // string | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
$editorial_drafts_create_request = new \Exponential\Client\Model\EditorialDraftsCreateRequest(); // \Exponential\Client\Model\EditorialDraftsCreateRequest

try {
    $result = $apiInstance->editorialDraftsCreate($object_id, $if_match, $editorial_drafts_create_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialDraftsCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **if_match** | **string**| The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] |
| **editorial_drafts_create_request** | [**\Exponential\Client\Model\EditorialDraftsCreateRequest**](../Model/EditorialDraftsCreateRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialVersion**](../Model/EditorialVersion.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialDraftsDiscard()`

```php
editorialDraftsDiscard($object_id, $version): \Exponential\Client\Model\EditorialVersion
```

Discards a draft the requester may remove.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int

try {
    $result = $apiInstance->editorialDraftsDiscard($object_id, $version);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialDraftsDiscard: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |

### Return type

[**\Exponential\Client\Model\EditorialVersion**](../Model/EditorialVersion.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialDraftsForm()`

```php
editorialDraftsForm($object_id, $version, $language, $if_none_match): \Exponential\Client\Model\EditorialForm
```

What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int
$language = 'language_example'; // string | Default: the draft's initial language.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialDraftsForm($object_id, $version, $language, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialDraftsForm: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |
| **language** | **string**| Default: the draft&#39;s initial language. | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialForm**](../Model/EditorialForm.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialDraftsPublish()`

```php
editorialDraftsPublish($object_id, $version, $if_match, $editorial_drafts_publish_request): \Exponential\Client\Model\EditorialScheduleResult
```

Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).

Optimistic concurrency: with expectedVersion, 409 conflict when another version than that one is published now; with If-Match (the ETag of the draft), 412 conflict when the draft changed since it was read. Nothing is published then. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int
$if_match = 'if_match_example'; // string | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
$editorial_drafts_publish_request = new \Exponential\Client\Model\EditorialDraftsPublishRequest(); // \Exponential\Client\Model\EditorialDraftsPublishRequest

try {
    $result = $apiInstance->editorialDraftsPublish($object_id, $version, $if_match, $editorial_drafts_publish_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialDraftsPublish: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |
| **if_match** | **string**| The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] |
| **editorial_drafts_publish_request** | [**\Exponential\Client\Model\EditorialDraftsPublishRequest**](../Model/EditorialDraftsPublishRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialScheduleResult**](../Model/EditorialScheduleResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialDraftsUpdate()`

```php
editorialDraftsUpdate($object_id, $version, $editorial_drafts_update_request, $if_match): \Exponential\Client\Model\EditorialVersion
```

Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).

The fields take the encoding of editorial.content.create (EditorialField). The rules are content/edit: the author of the draft who may edit the object in the language. With If-Match (the ETag of editorial.version, editorial.drafts.create or an earlier update): 412 conflict when the draft changed since; nothing is written. The answer carries the new ETag. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int
$editorial_drafts_update_request = new \Exponential\Client\Model\EditorialDraftsUpdateRequest(); // \Exponential\Client\Model\EditorialDraftsUpdateRequest
$if_match = 'if_match_example'; // string | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.

try {
    $result = $apiInstance->editorialDraftsUpdate($object_id, $version, $editorial_drafts_update_request, $if_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialDraftsUpdate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |
| **editorial_drafts_update_request** | [**\Exponential\Client\Model\EditorialDraftsUpdateRequest**](../Model/EditorialDraftsUpdateRequest.md)|  | |
| **if_match** | **string**| The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialVersion**](../Model/EditorialVersion.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialEditing()`

```php
editorialEditing($object_id, $if_none_match): \Exponential\Client\Model\EditorialEditing
```

Who is editing an object: its drafts changed in the last hour, by version, language and author id.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialEditing($object_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialEditing: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialEditing**](../Model/EditorialEditing.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialInbox()`

```php
editorialInbox($status, $role, $type, $limit, $offset, $if_none_match): \Exponential\Client\Model\EditorialInbox
```

The collaboration inbox of the requester: approvals and other items, newest first.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$status = 'all'; // string
$role = 'all'; // string
$type = 'type_example'; // string | A collaboration type (ezapprove ...).
$limit = 20; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialInbox($status, $role, $type, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialInbox: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **status** | **string**|  | [optional] [default to &#39;all&#39;] |
| **role** | **string**|  | [optional] [default to &#39;all&#39;] |
| **type** | **string**| A collaboration type (ezapprove ...). | [optional] |
| **limit** | **int**|  | [optional] [default to 20] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialInbox**](../Model/EditorialInbox.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLocationAdd()`

```php
editorialLocationAdd($object_id, $editorial_location_add_request): \Exponential\Client\Model\EditorialContentResult
```

Places content at one more location (GraphQL addLocation).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$editorial_location_add_request = new \Exponential\Client\Model\EditorialLocationAddRequest(); // \Exponential\Client\Model\EditorialLocationAddRequest

try {
    $result = $apiInstance->editorialLocationAdd($object_id, $editorial_location_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLocationAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **editorial_location_add_request** | [**\Exponential\Client\Model\EditorialLocationAddRequest**](../Model/EditorialLocationAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\EditorialContentResult**](../Model/EditorialContentResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLocationHide()`

```php
editorialLocationHide($node_id): \Exponential\Client\Model\EditorialContentResult
```

Hides a location and what is below it (GraphQL hideContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int

try {
    $result = $apiInstance->editorialLocationHide($node_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLocationHide: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\EditorialContentResult**](../Model/EditorialContentResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLocationMove()`

```php
editorialLocationMove($node_id, $editorial_location_move_request): \Exponential\Client\Model\EditorialContentResult
```

Moves a location below another (GraphQL moveContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$editorial_location_move_request = new \Exponential\Client\Model\EditorialLocationMoveRequest(); // \Exponential\Client\Model\EditorialLocationMoveRequest

try {
    $result = $apiInstance->editorialLocationMove($node_id, $editorial_location_move_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLocationMove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **editorial_location_move_request** | [**\Exponential\Client\Model\EditorialLocationMoveRequest**](../Model/EditorialLocationMoveRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\EditorialContentResult**](../Model/EditorialContentResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLocationRemove()`

```php
editorialLocationRemove($node_id, $editorial_location_remove_request): \Exponential\Client\Model\EditorialContentResult
```

Removes a location, to the trash by default (GraphQL deleteContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$editorial_location_remove_request = new \Exponential\Client\Model\EditorialLocationRemoveRequest(); // \Exponential\Client\Model\EditorialLocationRemoveRequest

try {
    $result = $apiInstance->editorialLocationRemove($node_id, $editorial_location_remove_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLocationRemove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **editorial_location_remove_request** | [**\Exponential\Client\Model\EditorialLocationRemoveRequest**](../Model/EditorialLocationRemoveRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialContentResult**](../Model/EditorialContentResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLocationReveal()`

```php
editorialLocationReveal($node_id): \Exponential\Client\Model\EditorialContentResult
```

Reveals a hidden location (GraphQL revealContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int

try {
    $result = $apiInstance->editorialLocationReveal($node_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLocationReveal: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\EditorialContentResult**](../Model/EditorialContentResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLockAcquire()`

```php
editorialLockAcquire($object_id, $editorial_lock_acquire_request): \Exponential\Client\Model\EditorialLock
```

Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$editorial_lock_acquire_request = new \Exponential\Client\Model\EditorialLockAcquireRequest(); // \Exponential\Client\Model\EditorialLockAcquireRequest

try {
    $result = $apiInstance->editorialLockAcquire($object_id, $editorial_lock_acquire_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLockAcquire: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **editorial_lock_acquire_request** | [**\Exponential\Client\Model\EditorialLockAcquireRequest**](../Model/EditorialLockAcquireRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialLock**](../Model/EditorialLock.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLockForceRelease()`

```php
editorialLockForceRelease($object_id, $editorial_lock_force_release_request): \Exponential\Client\Model\EditorialLock
```

Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$editorial_lock_force_release_request = new \Exponential\Client\Model\EditorialLockForceReleaseRequest(); // \Exponential\Client\Model\EditorialLockForceReleaseRequest

try {
    $result = $apiInstance->editorialLockForceRelease($object_id, $editorial_lock_force_release_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLockForceRelease: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **editorial_lock_force_release_request** | [**\Exponential\Client\Model\EditorialLockForceReleaseRequest**](../Model/EditorialLockForceReleaseRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialLock**](../Model/EditorialLock.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLockGet()`

```php
editorialLockGet($object_id, $language, $if_none_match): \Exponential\Client\Model\EditorialLock
```

Who holds an object in a language for editing, since when and until when.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$language = 'language_example'; // string | Default: the object's main language.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialLockGet($object_id, $language, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLockGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **language** | **string**| Default: the object&#39;s main language. | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialLock**](../Model/EditorialLock.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialLockRelease()`

```php
editorialLockRelease($object_id, $editorial_lock_force_release_request): \Exponential\Client\Model\EditorialLock
```

Gives back one's own edit lock of an object in a language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$editorial_lock_force_release_request = new \Exponential\Client\Model\EditorialLockForceReleaseRequest(); // \Exponential\Client\Model\EditorialLockForceReleaseRequest

try {
    $result = $apiInstance->editorialLockRelease($object_id, $editorial_lock_force_release_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialLockRelease: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **editorial_lock_force_release_request** | [**\Exponential\Client\Model\EditorialLockForceReleaseRequest**](../Model/EditorialLockForceReleaseRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialLock**](../Model/EditorialLock.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialMyDrafts()`

```php
editorialMyDrafts($limit, $offset, $if_none_match): \Exponential\Client\Model\EditorialMyDraftPage
```

The drafts of the requester, newest first (content/draft).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$limit = 20; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialMyDrafts($limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialMyDrafts: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **int**|  | [optional] [default to 20] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialMyDraftPage**](../Model/EditorialMyDraftPage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialPreviewToken()`

```php
editorialPreviewToken($object_id, $version, $editorial_preview_token_request): \Exponential\Client\Model\EditorialPreviewToken
```

A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int
$editorial_preview_token_request = new \Exponential\Client\Model\EditorialPreviewTokenRequest(); // \Exponential\Client\Model\EditorialPreviewTokenRequest

try {
    $result = $apiInstance->editorialPreviewToken($object_id, $version, $editorial_preview_token_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialPreviewToken: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |
| **editorial_preview_token_request** | [**\Exponential\Client\Model\EditorialPreviewTokenRequest**](../Model/EditorialPreviewTokenRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialPreviewToken**](../Model/EditorialPreviewToken.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialSchedule()`

```php
editorialSchedule($object_id, $if_none_match): \Exponential\Client\Model\EditorialSchedule
```

When an object is to be published and taken down, and whether its class can be scheduled.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialSchedule($object_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialSchedule: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialSchedule**](../Model/EditorialSchedule.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialScheduleSet()`

```php
editorialScheduleSet($object_id, $version, $editorial_schedule_set_request): \Exponential\Client\Model\EditorialScheduleResult
```

Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int
$editorial_schedule_set_request = new \Exponential\Client\Model\EditorialScheduleSetRequest(); // \Exponential\Client\Model\EditorialScheduleSetRequest

try {
    $result = $apiInstance->editorialScheduleSet($object_id, $version, $editorial_schedule_set_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialScheduleSet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |
| **editorial_schedule_set_request** | [**\Exponential\Client\Model\EditorialScheduleSetRequest**](../Model/EditorialScheduleSetRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialScheduleResult**](../Model/EditorialScheduleResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialTranslationAdd()`

```php
editorialTranslationAdd($object_id, $language, $editorial_translation_add_request): \Exponential\Client\Model\EditorialContentResult
```

Adds a translation copied from the main language, with these fields (GraphQL translateContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$language = 'language_example'; // string
$editorial_translation_add_request = new \Exponential\Client\Model\EditorialTranslationAddRequest(); // \Exponential\Client\Model\EditorialTranslationAddRequest

try {
    $result = $apiInstance->editorialTranslationAdd($object_id, $language, $editorial_translation_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialTranslationAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **language** | **string**|  | |
| **editorial_translation_add_request** | [**\Exponential\Client\Model\EditorialTranslationAddRequest**](../Model/EditorialTranslationAddRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialContentResult**](../Model/EditorialContentResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialTranslationRemove()`

```php
editorialTranslationRemove($object_id, $language): \Exponential\Client\Model\EditorialContentResult
```

Removes a translation (content/removetranslation); never the main or the last language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$language = 'language_example'; // string

try {
    $result = $apiInstance->editorialTranslationRemove($object_id, $language);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialTranslationRemove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **language** | **string**|  | |

### Return type

[**\Exponential\Client\Model\EditorialContentResult**](../Model/EditorialContentResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialVersion()`

```php
editorialVersion($object_id, $version, $if_none_match): \Exponential\Client\Model\EditorialVersion
```

One version of an object.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialVersion($object_id, $version, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialVersion: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialVersion**](../Model/EditorialVersion.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `editorialVersions()`

```php
editorialVersions($object_id, $status, $limit, $offset, $if_none_match): \Exponential\Client\Model\EditorialVersionPage
```

The versions of an object the requester may read, newest first.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\EditorialApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$status = 'all'; // string
$limit = 20; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->editorialVersions($object_id, $status, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EditorialApi->editorialVersions: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **status** | **string**|  | [optional] [default to &#39;all&#39;] |
| **limit** | **int**|  | [optional] [default to 20] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\EditorialVersionPage**](../Model/EditorialVersionPage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
