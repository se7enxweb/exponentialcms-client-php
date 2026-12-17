# Exponential\Client\BookmarksApi

The signed-in user&#39;s bookmarks of content, with their folders.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**bookmarksAdd()**](BookmarksApi.md#bookmarksAdd) | **POST** /bookmarks/bookmarks | Bookmarks a node the user may read, optionally in one of their folders. |
| [**bookmarksFolders()**](BookmarksApi.md#bookmarksFolders) | **GET** /bookmarks/folders | The user&#39;s bookmark folders. |
| [**bookmarksList()**](BookmarksApi.md#bookmarksList) | **GET** /bookmarks/bookmarks | The user&#39;s bookmarks: all of them, or those of one folder (0: the top level). |
| [**bookmarksRemove()**](BookmarksApi.md#bookmarksRemove) | **DELETE** /bookmarks/bookmarks/{id} | Removes one of the user&#39;s bookmarks. |


## `bookmarksAdd()`

```php
bookmarksAdd($bookmarks_add_request): \Exponential\Client\Model\BookmarksBookmark
```

Bookmarks a node the user may read, optionally in one of their folders.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BookmarksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$bookmarks_add_request = new \Exponential\Client\Model\BookmarksAddRequest(); // \Exponential\Client\Model\BookmarksAddRequest

try {
    $result = $apiInstance->bookmarksAdd($bookmarks_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BookmarksApi->bookmarksAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **bookmarks_add_request** | [**\Exponential\Client\Model\BookmarksAddRequest**](../Model/BookmarksAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\BookmarksBookmark**](../Model/BookmarksBookmark.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `bookmarksFolders()`

```php
bookmarksFolders($if_none_match): \Exponential\Client\Model\BookmarksFolders
```

The user's bookmark folders.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BookmarksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->bookmarksFolders($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BookmarksApi->bookmarksFolders: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\BookmarksFolders**](../Model/BookmarksFolders.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `bookmarksList()`

```php
bookmarksList($folder_id, $limit, $offset, $if_none_match): \Exponential\Client\Model\BookmarksBookmarks
```

The user's bookmarks: all of them, or those of one folder (0: the top level).

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BookmarksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$folder_id = 56; // int
$limit = 50; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->bookmarksList($folder_id, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BookmarksApi->bookmarksList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **folder_id** | **int**|  | [optional] |
| **limit** | **int**|  | [optional] [default to 50] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\BookmarksBookmarks**](../Model/BookmarksBookmarks.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `bookmarksRemove()`

```php
bookmarksRemove($id): \Exponential\Client\Model\BookmarksBookmarks
```

Removes one of the user's bookmarks.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\BookmarksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->bookmarksRemove($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling BookmarksApi->bookmarksRemove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\BookmarksBookmarks**](../Model/BookmarksBookmarks.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
