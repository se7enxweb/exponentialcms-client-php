# Exponential\Client\CollaborationApi

The requester&#39;s collaboration groups and items with participants and messages: file, read, comment.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**collaborationGroups()**](CollaborationApi.md#collaborationGroups) | **GET** /collaboration/groups | The requester&#39;s collaboration groups, with their item and unread counts. |
| [**collaborationGroupsCreate()**](CollaborationApi.md#collaborationGroupsCreate) | **POST** /collaboration/groups | Creates a group of the requester, as the collaboration page does. |
| [**collaborationGroupsDelete()**](CollaborationApi.md#collaborationGroupsDelete) | **DELETE** /collaboration/groups/{id} | Deletes a group of the requester and its subgroups; their items go to the main group, never away. |
| [**collaborationGroupsRename()**](CollaborationApi.md#collaborationGroupsRename) | **PATCH** /collaboration/groups/{id} | Renames a group of the requester; never the main group. |
| [**collaborationItem()**](CollaborationApi.md#collaborationItem) | **GET** /collaboration/items/{id} | One item with its participants and messages (by user id and name only). Reading it does not mark it read. |
| [**collaborationItems()**](CollaborationApi.md#collaborationItems) | **GET** /collaboration/items | The requester&#39;s collaboration items by group, state, role, type and read state, newest first. |
| [**collaborationItemsMarkRead()**](CollaborationApi.md#collaborationItemsMarkRead) | **POST** /collaboration/items/{id}/read | Marks an item and its messages read for the requester, as opening it on the collaboration page does. |
| [**collaborationItemsMove()**](CollaborationApi.md#collaborationItemsMove) | **POST** /collaboration/items/{id}/group | Files an item the requester takes part in into one of the requester&#39;s groups. |
| [**collaborationMessagesAdd()**](CollaborationApi.md#collaborationMessagesAdd) | **POST** /collaboration/items/{id}/messages | Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting. |


## `collaborationGroups()`

```php
collaborationGroups($if_none_match): \Exponential\Client\Model\CollaborationGroups
```

The requester's collaboration groups, with their item and unread counts.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->collaborationGroups($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationGroups: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CollaborationGroups**](../Model/CollaborationGroups.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `collaborationGroupsCreate()`

```php
collaborationGroupsCreate($collaboration_groups_create_request): \Exponential\Client\Model\CollaborationGroup
```

Creates a group of the requester, as the collaboration page does.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$collaboration_groups_create_request = new \Exponential\Client\Model\CollaborationGroupsCreateRequest(); // \Exponential\Client\Model\CollaborationGroupsCreateRequest

try {
    $result = $apiInstance->collaborationGroupsCreate($collaboration_groups_create_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationGroupsCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **collaboration_groups_create_request** | [**\Exponential\Client\Model\CollaborationGroupsCreateRequest**](../Model/CollaborationGroupsCreateRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CollaborationGroup**](../Model/CollaborationGroup.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `collaborationGroupsDelete()`

```php
collaborationGroupsDelete($id): \Exponential\Client\Model\CollaborationGroupDeleted
```

Deletes a group of the requester and its subgroups; their items go to the main group, never away.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->collaborationGroupsDelete($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationGroupsDelete: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\CollaborationGroupDeleted**](../Model/CollaborationGroupDeleted.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `collaborationGroupsRename()`

```php
collaborationGroupsRename($id, $collaboration_groups_rename_request): \Exponential\Client\Model\CollaborationGroup
```

Renames a group of the requester; never the main group.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$collaboration_groups_rename_request = new \Exponential\Client\Model\CollaborationGroupsRenameRequest(); // \Exponential\Client\Model\CollaborationGroupsRenameRequest

try {
    $result = $apiInstance->collaborationGroupsRename($id, $collaboration_groups_rename_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationGroupsRename: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **collaboration_groups_rename_request** | [**\Exponential\Client\Model\CollaborationGroupsRenameRequest**](../Model/CollaborationGroupsRenameRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CollaborationGroup**](../Model/CollaborationGroup.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `collaborationItem()`

```php
collaborationItem($id, $message_limit, $message_offset, $if_none_match): \Exponential\Client\Model\CollaborationItemDetail
```

One item with its participants and messages (by user id and name only). Reading it does not mark it read.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$message_limit = 50; // int
$message_offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->collaborationItem($id, $message_limit, $message_offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationItem: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **message_limit** | **int**|  | [optional] [default to 50] |
| **message_offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CollaborationItemDetail**](../Model/CollaborationItemDetail.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `collaborationItems()`

```php
collaborationItems($group_id, $status, $role, $type, $read, $limit, $offset, $if_none_match): \Exponential\Client\Model\CollaborationItems
```

The requester's collaboration items by group, state, role, type and read state, newest first.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$group_id = 0; // int | 0: every group.
$status = 'all'; // string
$role = 'all'; // string
$type = 'type_example'; // string | A collaboration type (ezapprove ...).
$read = 'all'; // string
$limit = 20; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->collaborationItems($group_id, $status, $role, $type, $read, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationItems: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **group_id** | **int**| 0: every group. | [optional] [default to 0] |
| **status** | **string**|  | [optional] [default to &#39;all&#39;] |
| **role** | **string**|  | [optional] [default to &#39;all&#39;] |
| **type** | **string**| A collaboration type (ezapprove ...). | [optional] |
| **read** | **string**|  | [optional] [default to &#39;all&#39;] |
| **limit** | **int**|  | [optional] [default to 20] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CollaborationItems**](../Model/CollaborationItems.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `collaborationItemsMarkRead()`

```php
collaborationItemsMarkRead($id): \Exponential\Client\Model\CollaborationItem
```

Marks an item and its messages read for the requester, as opening it on the collaboration page does.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->collaborationItemsMarkRead($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationItemsMarkRead: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\CollaborationItem**](../Model/CollaborationItem.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `collaborationItemsMove()`

```php
collaborationItemsMove($id, $collaboration_items_move_request): \Exponential\Client\Model\CollaborationItem
```

Files an item the requester takes part in into one of the requester's groups.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$collaboration_items_move_request = new \Exponential\Client\Model\CollaborationItemsMoveRequest(); // \Exponential\Client\Model\CollaborationItemsMoveRequest

try {
    $result = $apiInstance->collaborationItemsMove($id, $collaboration_items_move_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationItemsMove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **collaboration_items_move_request** | [**\Exponential\Client\Model\CollaborationItemsMoveRequest**](../Model/CollaborationItemsMoveRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CollaborationItem**](../Model/CollaborationItem.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `collaborationMessagesAdd()`

```php
collaborationMessagesAdd($id, $collaboration_messages_add_request): \Exponential\Client\Model\CollaborationMessage
```

Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CollaborationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$collaboration_messages_add_request = new \Exponential\Client\Model\CollaborationMessagesAddRequest(); // \Exponential\Client\Model\CollaborationMessagesAddRequest

try {
    $result = $apiInstance->collaborationMessagesAdd($id, $collaboration_messages_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CollaborationApi->collaborationMessagesAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **collaboration_messages_add_request** | [**\Exponential\Client\Model\CollaborationMessagesAddRequest**](../Model/CollaborationMessagesAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CollaborationMessage**](../Model/CollaborationMessage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
