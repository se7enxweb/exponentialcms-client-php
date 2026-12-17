# Exponential\Client\UsersApi

The directory of user accounts for administrators, read only: state, last sign-in, groups and roles, as the page Check user accounts lists them.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**usersGet()**](UsersApi.md#usersGet) | **GET** /users/{id} | One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through. |
| [**usersGroups()**](UsersApi.md#usersGroups) | **GET** /users/groups | The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each. |
| [**usersList()**](UsersApi.md#usersList) | **GET** /users | The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles. |


## `usersGet()`

```php
usersGet($id, $if_none_match): \Exponential\Client\Model\UsersUser
```

One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UsersApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->usersGet($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UsersApi->usersGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\UsersUser**](../Model/UsersUser.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `usersGroups()`

```php
usersGroups($if_none_match): \Exponential\Client\Model\UsersGroups
```

The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UsersApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->usersGroups($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UsersApi->usersGroups: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\UsersGroups**](../Model/UsersGroups.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `usersList()`

```php
usersList($filter, $days, $group_node_id, $q, $sort, $order, $limit, $offset, $if_none_match): \Exponential\Client\Model\UsersList
```

The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UsersApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$filter = 'all'; // string | duplicate_email only with role/assign; inactive uses days.
$days = 180; // int | inactive: not seen for this many days.
$group_node_id = 56; // int | Only accounts placed below this group node.
$q = 'q_example'; // string | Text the login or name contains (also the address with role/assign).
$sort = 'name'; // string | email only with role/assign.
$order = 'asc'; // string
$limit = 25; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->usersList($filter, $days, $group_node_id, $q, $sort, $order, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UsersApi->usersList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **filter** | **string**| duplicate_email only with role/assign; inactive uses days. | [optional] [default to &#39;all&#39;] |
| **days** | **int**| inactive: not seen for this many days. | [optional] [default to 180] |
| **group_node_id** | **int**| Only accounts placed below this group node. | [optional] |
| **q** | **string**| Text the login or name contains (also the address with role/assign). | [optional] |
| **sort** | **string**| email only with role/assign. | [optional] [default to &#39;name&#39;] |
| **order** | **string**|  | [optional] [default to &#39;asc&#39;] |
| **limit** | **int**|  | [optional] [default to 25] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\UsersList**](../Model/UsersList.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
