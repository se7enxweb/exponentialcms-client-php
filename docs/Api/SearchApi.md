# Exponential\Client\SearchApi

Search for front ends: hits with highlights, sort, filters and facets, type-ahead suggestions, spelling, similar content, top phrases, saved searches with alerts.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**searchPage()**](SearchApi.md#searchPage) | **GET** /search/page | The site&#39;s search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \&quot;Did you mean\&quot;, the page of hits and the pager&#39;s numbers, from the same engine and settings. |
| [**searchQuery()**](SearchApi.md#searchQuery) | **GET** /search/query | Search: hits with highlights, filters, sort and facets. |
| [**searchSavedAlertGet()**](SearchApi.md#searchSavedAlertGet) | **GET** /search/saved/{id}/alert | Whether a saved search of the requester has an alert, and when it last ran and told. |
| [**searchSavedAlertSet()**](SearchApi.md#searchSavedAlertSet) | **PUT** /search/saved/{id}/alert | Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day). |
| [**searchSavedCreate()**](SearchApi.md#searchSavedCreate) | **POST** /search/saved | Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name. |
| [**searchSavedDelete()**](SearchApi.md#searchSavedDelete) | **DELETE** /search/saved/{id} | Removes a saved search of the requester. |
| [**searchSavedList()**](SearchApi.md#searchSavedList) | **GET** /search/saved | The requester&#39;s saved searches. |
| [**searchSavedRun()**](SearchApi.md#searchSavedRun) | **GET** /search/saved/{id}/run | Runs a saved search: the hits as search.query answers them. |
| [**searchSimilar()**](SearchApi.md#searchSimilar) | **GET** /search/similar | Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself. |
| [**searchSpell()**](SearchApi.md#searchSpell) | **GET** /search/spell | Spelling: the text as the engine&#39;s spell checker corrects it (ezfind); the kernel&#39;s engine has none and answers supported false. |
| [**searchSuggest()**](SearchApi.md#searchSuggest) | **GET** /search/suggest | Type-ahead: titles of content and phrases others searched for that start like the text. |
| [**searchTop()**](SearchApi.md#searchTop) | **GET** /search/top | The phrases searched for most, with how many hits they got on average. |


## `searchPage()`

```php
searchPage($path, $if_none_match): \Exponential\Client\Model\SearchPage
```

The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$path = ''; // string | The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchPage($path, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchPage: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **path** | **string**| The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page. | [optional] [default to &#39;&#39;] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchPage**](../Model/SearchPage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchQuery()`

```php
searchQuery($q, $classes, $subtree, $sections, $published_after, $published_before, $language, $sort, $facets, $limit, $offset, $if_none_match): \Exponential\Client\Model\SearchResults
```

Search: hits with highlights, filters, sort and facets.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$q = 'q_example'; // string | The text; empty finds everything the filters allow.
$classes = array('classes_example'); // string[] | Class identifiers.
$subtree = array(56); // int[] | Node ids: only below these.
$sections = array(56); // int[] | Section ids.
$published_after = 'published_after_example'; // string | ISO 8601 date or time.
$published_before = 'published_before_example'; // string | ISO 8601 date or time.
$language = 'language_example'; // string
$sort = 'relevance'; // string
$facets = array('facets_example'); // string[]
$limit = 10; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchQuery($q, $classes, $subtree, $sections, $published_after, $published_before, $language, $sort, $facets, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchQuery: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **q** | **string**| The text; empty finds everything the filters allow. | [optional] |
| **classes** | [**string[]**](../Model/string.md)| Class identifiers. | [optional] |
| **subtree** | [**int[]**](../Model/int.md)| Node ids: only below these. | [optional] |
| **sections** | [**int[]**](../Model/int.md)| Section ids. | [optional] |
| **published_after** | **string**| ISO 8601 date or time. | [optional] |
| **published_before** | **string**| ISO 8601 date or time. | [optional] |
| **language** | **string**|  | [optional] |
| **sort** | **string**|  | [optional] [default to &#39;relevance&#39;] |
| **facets** | [**string[]**](../Model/string.md)|  | [optional] |
| **limit** | **int**|  | [optional] [default to 10] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchResults**](../Model/SearchResults.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSavedAlertGet()`

```php
searchSavedAlertGet($id, $if_none_match): \Exponential\Client\Model\SearchSavedAlert
```

Whether a saved search of the requester has an alert, and when it last ran and told.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchSavedAlertGet($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSavedAlertGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchSavedAlert**](../Model/SearchSavedAlert.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSavedAlertSet()`

```php
searchSavedAlertSet($id, $search_saved_alert_set_request): \Exponential\Client\Model\SearchSavedAlert
```

Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$search_saved_alert_set_request = new \Exponential\Client\Model\SearchSavedAlertSetRequest(); // \Exponential\Client\Model\SearchSavedAlertSetRequest

try {
    $result = $apiInstance->searchSavedAlertSet($id, $search_saved_alert_set_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSavedAlertSet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **search_saved_alert_set_request** | [**\Exponential\Client\Model\SearchSavedAlertSetRequest**](../Model/SearchSavedAlertSetRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\SearchSavedAlert**](../Model/SearchSavedAlert.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSavedCreate()`

```php
searchSavedCreate($search_saved_create_request): \Exponential\Client\Model\SearchSaved
```

Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$search_saved_create_request = new \Exponential\Client\Model\SearchSavedCreateRequest(); // \Exponential\Client\Model\SearchSavedCreateRequest

try {
    $result = $apiInstance->searchSavedCreate($search_saved_create_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSavedCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **search_saved_create_request** | [**\Exponential\Client\Model\SearchSavedCreateRequest**](../Model/SearchSavedCreateRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\SearchSaved**](../Model/SearchSaved.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSavedDelete()`

```php
searchSavedDelete($id): \Exponential\Client\Model\SearchSavedRemoved
```

Removes a saved search of the requester.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->searchSavedDelete($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSavedDelete: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\SearchSavedRemoved**](../Model/SearchSavedRemoved.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSavedList()`

```php
searchSavedList($if_none_match): \Exponential\Client\Model\SearchSavedList
```

The requester's saved searches.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchSavedList($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSavedList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchSavedList**](../Model/SearchSavedList.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSavedRun()`

```php
searchSavedRun($id, $limit, $offset, $if_none_match): \Exponential\Client\Model\SearchResults
```

Runs a saved search: the hits as search.query answers them.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$limit = 10; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchSavedRun($id, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSavedRun: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **limit** | **int**|  | [optional] [default to 10] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchResults**](../Model/SearchResults.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSimilar()`

```php
searchSimilar($node_id, $classes, $same_class, $limit, $if_none_match): \Exponential\Client\Model\SearchSimilar
```

Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$classes = array('classes_example'); // string[] | Class identifiers; default: every class the contract shows the requester.
$same_class = True; // bool | true: only content of the location's class.
$limit = 5; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchSimilar($node_id, $classes, $same_class, $limit, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSimilar: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **classes** | [**string[]**](../Model/string.md)| Class identifiers; default: every class the contract shows the requester. | [optional] |
| **same_class** | **bool**| true: only content of the location&#39;s class. | [optional] |
| **limit** | **int**|  | [optional] [default to 5] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchSimilar**](../Model/SearchSimilar.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSpell()`

```php
searchSpell($q, $if_none_match): \Exponential\Client\Model\SearchSpelling
```

Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$q = 'q_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchSpell($q, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSpell: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **q** | **string**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchSpelling**](../Model/SearchSpelling.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchSuggest()`

```php
searchSuggest($q, $limit, $if_none_match): \Exponential\Client\Model\SearchSuggestions
```

Type-ahead: titles of content and phrases others searched for that start like the text.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$q = 'q_example'; // string
$limit = 6; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchSuggest($q, $limit, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchSuggest: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **q** | **string**|  | |
| **limit** | **int**|  | [optional] [default to 6] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchSuggestions**](../Model/SearchSuggestions.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `searchTop()`

```php
searchTop($limit, $offset, $zero_hits, $if_none_match): \Exponential\Client\Model\SearchTopPhrases
```

The phrases searched for most, with how many hits they got on average.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\SearchApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$limit = 20; // int
$offset = 0; // int
$zero_hits = True; // bool | true: only phrases that found nothing (content to write).
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->searchTop($limit, $offset, $zero_hits, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling SearchApi->searchTop: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **int**|  | [optional] [default to 20] |
| **offset** | **int**|  | [optional] [default to 0] |
| **zero_hits** | **bool**| true: only phrases that found nothing (content to write). | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\SearchTopPhrases**](../Model/SearchTopPhrases.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
