# Exponential\Client\ContentApi

Content and locations.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getContent()**](ContentApi.md#getContent) | **GET** /content/{contentId} | Content by its id. |
| [**getContentByRemoteId()**](ContentApi.md#getContentByRemoteId) | **GET** /content/remote/{remoteId} | Content by its remote id. |
| [**getLocation()**](ContentApi.md#getLocation) | **GET** /locations/{locationId} | The content at a location. |
| [**listChildren()**](ContentApi.md#listChildren) | **GET** /locations/{locationId}/children | The content below a location. |
| [**resolvePath()**](ContentApi.md#resolvePath) | **GET** /resolve | The content at a URL alias of the site (/about/company). |
| [**search()**](ContentApi.md#search) | **GET** /search | Search with the search engine of the site. |


## `getContent()`

```php
getContent($content_id, $lang, $image_aliases, $if_none_match): \Exponential\Client\Model\Content
```

Content by its id.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ContentApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$content_id = 56; // int | The content object id.
$lang = 'lang_example'; // string | The translation to read (eng-GB); default: the siteaccess languages in order.
$image_aliases = 'image_aliases_example'; // string | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->getContent($content_id, $lang, $image_aliases, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContentApi->getContent: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **content_id** | **int**| The content object id. | |
| **lang** | **string**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **string**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\Content**](../Model/Content.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getContentByRemoteId()`

```php
getContentByRemoteId($remote_id, $lang, $image_aliases, $if_none_match): \Exponential\Client\Model\Content
```

Content by its remote id.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ContentApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$remote_id = 'remote_id_example'; // string | The remote id of the content object.
$lang = 'lang_example'; // string | The translation to read (eng-GB); default: the siteaccess languages in order.
$image_aliases = 'image_aliases_example'; // string | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->getContentByRemoteId($remote_id, $lang, $image_aliases, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContentApi->getContentByRemoteId: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **remote_id** | **string**| The remote id of the content object. | |
| **lang** | **string**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **string**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\Content**](../Model/Content.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getLocation()`

```php
getLocation($location_id, $lang, $image_aliases, $if_none_match): \Exponential\Client\Model\Content
```

The content at a location.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ContentApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$location_id = 56; // int | The location (node) id.
$lang = 'lang_example'; // string | The translation to read (eng-GB); default: the siteaccess languages in order.
$image_aliases = 'image_aliases_example'; // string | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->getLocation($location_id, $lang, $image_aliases, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContentApi->getLocation: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **location_id** | **int**| The location (node) id. | |
| **lang** | **string**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **string**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\Content**](../Model/Content.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `listChildren()`

```php
listChildren($location_id, $lang, $image_aliases, $limit, $offset, $cursor, $sort, $order, $class, $depth, $if_none_match): \Exponential\Client\Model\ContentPage
```

The content below a location.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ContentApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$location_id = 56; // int | The location (node) id.
$lang = 'lang_example'; // string | The translation to read (eng-GB); default: the siteaccess languages in order.
$image_aliases = 'image_aliases_example'; // string | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
$limit = 56; // int | Items per page (rest.ini DefaultLimit, at most MaxLimit).
$offset = 56; // int | Items to skip.
$cursor = 'cursor_example'; // string | The nextCursor of the page before (instead of offset).
$sort = 'sort_example'; // string | What the list is sorted by; default: the sorting of the parent location.
$order = 'order_example'; // string | ASC or DESC (with sort).
$class = 'class_example'; // string | Comma separated class identifiers: only these.
$depth = 56; // int | How deep (default 1: the children).
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->listChildren($location_id, $lang, $image_aliases, $limit, $offset, $cursor, $sort, $order, $class, $depth, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContentApi->listChildren: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **location_id** | **int**| The location (node) id. | |
| **lang** | **string**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **string**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **limit** | **int**| Items per page (rest.ini DefaultLimit, at most MaxLimit). | [optional] |
| **offset** | **int**| Items to skip. | [optional] |
| **cursor** | **string**| The nextCursor of the page before (instead of offset). | [optional] |
| **sort** | **string**| What the list is sorted by; default: the sorting of the parent location. | [optional] |
| **order** | **string**| ASC or DESC (with sort). | [optional] |
| **class** | **string**| Comma separated class identifiers: only these. | [optional] |
| **depth** | **int**| How deep (default 1: the children). | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ContentPage**](../Model/ContentPage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `resolvePath()`

```php
resolvePath($url_alias, $path, $lang, $image_aliases, $if_none_match): \Exponential\Client\Model\Content
```

The content at a URL alias of the site (/about/company).

Send urlAlias; path is the same parameter under its old name, deprecated. One of them is required (400 without).

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ContentApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$url_alias = 'url_alias_example'; // string | The URL alias; / is the root of the siteaccess.
$path = 'path_example'; // string | Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent.
$lang = 'lang_example'; // string | The translation to read (eng-GB); default: the siteaccess languages in order.
$image_aliases = 'image_aliases_example'; // string | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->resolvePath($url_alias, $path, $lang, $image_aliases, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContentApi->resolvePath: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **url_alias** | **string**| The URL alias; / is the root of the siteaccess. | [optional] |
| **path** | **string**| Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent. | [optional] |
| **lang** | **string**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **string**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\Content**](../Model/Content.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `search()`

```php
search($q, $class, $parent_location_id, $lang, $image_aliases, $limit, $offset, $cursor, $if_none_match): \Exponential\Client\Model\ContentPage
```

Search with the search engine of the site.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ContentApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$q = 'q_example'; // string | The words to search for.
$class = 'class_example'; // string | Comma separated class identifiers: only these.
$parent_location_id = 56; // int | Only items below this location (default: the root of the siteaccess).
$lang = 'lang_example'; // string | The translation to read (eng-GB); default: the siteaccess languages in order.
$image_aliases = 'image_aliases_example'; // string | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
$limit = 56; // int | Items per page (rest.ini DefaultLimit, at most MaxLimit).
$offset = 56; // int | Items to skip.
$cursor = 'cursor_example'; // string | The nextCursor of the page before (instead of offset).
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->search($q, $class, $parent_location_id, $lang, $image_aliases, $limit, $offset, $cursor, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContentApi->search: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **q** | **string**| The words to search for. | |
| **class** | **string**| Comma separated class identifiers: only these. | [optional] |
| **parent_location_id** | **int**| Only items below this location (default: the root of the siteaccess). | [optional] |
| **lang** | **string**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **string**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **limit** | **int**| Items per page (rest.ini DefaultLimit, at most MaxLimit). | [optional] |
| **offset** | **int**| Items to skip. | [optional] |
| **cursor** | **string**| The nextCursor of the page before (instead of offset). | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ContentPage**](../Model/ContentPage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
