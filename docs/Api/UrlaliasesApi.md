# Exponential\Client\UrlaliasesApi

The addresses of a node (generated and custom aliases) and the URL wildcards, read and managed as the URL alias pages manage them.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**urlaliasesNode()**](UrlaliasesApi.md#urlaliasesNode) | **GET** /urlaliases/nodes/{nodeId} | The addresses of a node: the generated one per language and its custom aliases, paged. |
| [**urlaliasesNodeAdd()**](UrlaliasesApi.md#urlaliasesNodeAdd) | **POST** /urlaliases/nodes/{nodeId}/aliases | Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way. |
| [**urlaliasesNodeRemove()**](UrlaliasesApi.md#urlaliasesNodeRemove) | **DELETE** /urlaliases/nodes/{nodeId}/aliases/{key} | Removes one custom alias of a node. |
| [**urlaliasesWildcards()**](UrlaliasesApi.md#urlaliasesWildcards) | **GET** /urlaliases/wildcards | The URL wildcards, by text and kind, as the wildcard page lists them. |
| [**urlaliasesWildcardsAdd()**](UrlaliasesApi.md#urlaliasesWildcardsAdd) | **POST** /urlaliases/wildcards | Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern. |
| [**urlaliasesWildcardsRemove()**](UrlaliasesApi.md#urlaliasesWildcardsRemove) | **DELETE** /urlaliases/wildcards/{id} | Removes one wildcard. |


## `urlaliasesNode()`

```php
urlaliasesNode($node_id, $limit, $offset, $if_none_match): \Exponential\Client\Model\UrlaliasesNode
```

The addresses of a node: the generated one per language and its custom aliases, paged.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UrlaliasesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$limit = 25; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->urlaliasesNode($node_id, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UrlaliasesApi->urlaliasesNode: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **limit** | **int**|  | [optional] [default to 25] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\UrlaliasesNode**](../Model/UrlaliasesNode.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `urlaliasesNodeAdd()`

```php
urlaliasesNodeAdd($node_id, $urlaliases_node_add_request): \Exponential\Client\Model\UrlaliasesAdded
```

Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UrlaliasesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$urlaliases_node_add_request = new \Exponential\Client\Model\UrlaliasesNodeAddRequest(); // \Exponential\Client\Model\UrlaliasesNodeAddRequest

try {
    $result = $apiInstance->urlaliasesNodeAdd($node_id, $urlaliases_node_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UrlaliasesApi->urlaliasesNodeAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **urlaliases_node_add_request** | [**\Exponential\Client\Model\UrlaliasesNodeAddRequest**](../Model/UrlaliasesNodeAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\UrlaliasesAdded**](../Model/UrlaliasesAdded.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `urlaliasesNodeRemove()`

```php
urlaliasesNodeRemove($node_id, $key): \Exponential\Client\Model\UrlaliasesRemoved
```

Removes one custom alias of a node.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UrlaliasesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$key = 'key_example'; // string

try {
    $result = $apiInstance->urlaliasesNodeRemove($node_id, $key);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UrlaliasesApi->urlaliasesNodeRemove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **key** | **string**|  | |

### Return type

[**\Exponential\Client\Model\UrlaliasesRemoved**](../Model/UrlaliasesRemoved.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `urlaliasesWildcards()`

```php
urlaliasesWildcards($q, $kind, $limit, $offset, $if_none_match): \Exponential\Client\Model\UrlaliasesWildcards
```

The URL wildcards, by text and kind, as the wildcard page lists them.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UrlaliasesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$q = 'q_example'; // string | Text the pattern or the destination contains.
$kind = 'all'; // string
$limit = 25; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->urlaliasesWildcards($q, $kind, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UrlaliasesApi->urlaliasesWildcards: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **q** | **string**| Text the pattern or the destination contains. | [optional] |
| **kind** | **string**|  | [optional] [default to &#39;all&#39;] |
| **limit** | **int**|  | [optional] [default to 25] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\UrlaliasesWildcards**](../Model/UrlaliasesWildcards.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `urlaliasesWildcardsAdd()`

```php
urlaliasesWildcardsAdd($urlaliases_wildcards_add_request): \Exponential\Client\Model\UrlaliasesWildcard
```

Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UrlaliasesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$urlaliases_wildcards_add_request = new \Exponential\Client\Model\UrlaliasesWildcardsAddRequest(); // \Exponential\Client\Model\UrlaliasesWildcardsAddRequest

try {
    $result = $apiInstance->urlaliasesWildcardsAdd($urlaliases_wildcards_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UrlaliasesApi->urlaliasesWildcardsAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **urlaliases_wildcards_add_request** | [**\Exponential\Client\Model\UrlaliasesWildcardsAddRequest**](../Model/UrlaliasesWildcardsAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\UrlaliasesWildcard**](../Model/UrlaliasesWildcard.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `urlaliasesWildcardsRemove()`

```php
urlaliasesWildcardsRemove($id): \Exponential\Client\Model\UrlaliasesRemoved
```

Removes one wildcard.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\UrlaliasesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->urlaliasesWildcardsRemove($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling UrlaliasesApi->urlaliasesWildcardsRemove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\UrlaliasesRemoved**](../Model/UrlaliasesRemoved.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
