# Exponential\Client\ViewApi

The view of an address as the site&#39;s design renders it: location, view mode, template override, view parameters.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**viewResolve()**](ViewApi.md#viewResolve) | **GET** /view/resolve | The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve. |


## `viewResolve()`

```php
viewResolve($path, $node_id, $view_mode, $query, $if_none_match): \Exponential\Client\Model\ViewResolution
```

The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.

Optional: part of the feature set view; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ViewApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$path = 'path_example'; // string | The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page.
$node_id = 56; // int | A location instead of a path.
$view_mode = 'view_mode_example'; // string | The view mode (full, line, embed ...); default full, or the mode a path content/view/<mode>/<id> names.
$query = 'query_example'; // string | The query of the address, for redirects of old addresses with one.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->viewResolve($path, $node_id, $view_mode, $query, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ViewApi->viewResolve: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **path** | **string**| The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page. | [optional] |
| **node_id** | **int**| A location instead of a path. | [optional] |
| **view_mode** | **string**| The view mode (full, line, embed ...); default full, or the mode a path content/view/&lt;mode&gt;/&lt;id&gt; names. | [optional] |
| **query** | **string**| The query of the address, for redirects of old addresses with one. | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ViewResolution**](../Model/ViewResolution.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
