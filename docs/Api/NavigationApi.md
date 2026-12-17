# Exponential\Client\NavigationApi

Menus and the breadcrumb, as the requester may read them.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**navigationBreadcrumb()**](NavigationApi.md#navigationBreadcrumb) | **GET** /navigation/breadcrumb | The path from the site&#39;s root to a node, as the requester may read it. |
| [**navigationMenu()**](NavigationApi.md#navigationMenu) | **GET** /navigation/menu | The menu below a node (the site&#39;s root by default), up to four levels, as the parent sorts its children. |


## `navigationBreadcrumb()`

```php
navigationBreadcrumb($node_id, $if_none_match): \Exponential\Client\Model\NavigationBreadcrumb
```

The path from the site's root to a node, as the requester may read it.

Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NavigationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->navigationBreadcrumb($node_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NavigationApi->navigationBreadcrumb: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\NavigationBreadcrumb**](../Model/NavigationBreadcrumb.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `navigationMenu()`

```php
navigationMenu($root_node_id, $kind, $classes, $depth, $limit, $if_none_match): \Exponential\Client\Model\NavigationMenu
```

The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.

Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\NavigationApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$root_node_id = 56; // int
$kind = 'top'; // string | top or left: the classes of menu.ini [MenuContentSettings]; all: every class.
$classes = array('classes_example'); // string[] | These classes instead of the kind's.
$depth = 1; // int
$limit = 50; // int | Children per level at most.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->navigationMenu($root_node_id, $kind, $classes, $depth, $limit, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling NavigationApi->navigationMenu: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **root_node_id** | **int**|  | [optional] |
| **kind** | **string**| top or left: the classes of menu.ini [MenuContentSettings]; all: every class. | [optional] [default to &#39;top&#39;] |
| **classes** | [**string[]**](../Model/string.md)| These classes instead of the kind&#39;s. | [optional] |
| **depth** | **int**|  | [optional] [default to 1] |
| **limit** | **int**| Children per level at most. | [optional] [default to 50] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\NavigationMenu**](../Model/NavigationMenu.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
