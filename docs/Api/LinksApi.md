# Exponential\Client\LinksApi

The external links of the content: broken, never checked or fine, and the content that uses each.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**linksGet()**](LinksApi.md#linksGet) | **GET** /links/{id} | One link and the content that uses it. |
| [**linksList()**](LinksApi.md#linksList) | **GET** /links | The external links of published content, by state and text. |
| [**linksSetValid()**](LinksApi.md#linksSetValid) | **PATCH** /links/{id} | Marks a link valid or invalid, as \&quot;Set valid\&quot; and \&quot;Set invalid\&quot; of the URL management do. |


## `linksGet()`

```php
linksGet($id, $if_none_match): \Exponential\Client\Model\LinksDetail
```

One link and the content that uses it.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\LinksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->linksGet($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling LinksApi->linksGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\LinksDetail**](../Model/LinksDetail.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `linksList()`

```php
linksList($valid, $checked, $q, $sort, $limit, $offset, $if_none_match): \Exponential\Client\Model\LinksList
```

The external links of published content, by state and text.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\LinksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$valid = True; // bool | true: only valid links; false: only broken ones.
$checked = 'checked_example'; // string | never: links the link check has not seen yet.
$q = 'q_example'; // string | Text the address contains (any case).
$sort = 'address'; // string
$limit = 50; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->linksList($valid, $checked, $q, $sort, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling LinksApi->linksList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **valid** | **bool**| true: only valid links; false: only broken ones. | [optional] |
| **checked** | **string**| never: links the link check has not seen yet. | [optional] |
| **q** | **string**| Text the address contains (any case). | [optional] |
| **sort** | **string**|  | [optional] [default to &#39;address&#39;] |
| **limit** | **int**|  | [optional] [default to 50] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\LinksList**](../Model/LinksList.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `linksSetValid()`

```php
linksSetValid($id, $links_set_valid_request): \Exponential\Client\Model\LinksLink
```

Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\LinksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$links_set_valid_request = new \Exponential\Client\Model\LinksSetValidRequest(); // \Exponential\Client\Model\LinksSetValidRequest

try {
    $result = $apiInstance->linksSetValid($id, $links_set_valid_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling LinksApi->linksSetValid: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **links_set_valid_request** | [**\Exponential\Client\Model\LinksSetValidRequest**](../Model/LinksSetValidRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\LinksLink**](../Model/LinksLink.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
