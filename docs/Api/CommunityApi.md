# Exponential\Client\CommunityApi

Comments, reviews with stars, and poll results.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**communityCommentsAdd()**](CommunityApi.md#communityCommentsAdd) | **POST** /community/comments | Comments on a node, as the requester (anonymous when the anonymous role may). |
| [**communityCommentsList()**](CommunityApi.md#communityCommentsList) | **GET** /community/comments | The comments below a node, oldest or newest first. |
| [**communityCommentsModerate()**](CommunityApi.md#communityCommentsModerate) | **POST** /community/comments/{nodeId}/moderate | Hides or reveals a comment or a review (moderation). |
| [**communityPollsResults()**](CommunityApi.md#communityPollsResults) | **GET** /community/polls/{nodeId}/results | The votes of a poll per choice; vote with forms.submit. |
| [**communityReviewsAdd()**](CommunityApi.md#communityReviewsAdd) | **POST** /community/reviews | Reviews a product: the fields of the review class, rating 1 to 5. |
| [**communityReviewsList()**](CommunityApi.md#communityReviewsList) | **GET** /community/reviews | The reviews of a product, newest first, with the average and the stars. |


## `communityCommentsAdd()`

```php
communityCommentsAdd($community_comments_add_request): \Exponential\Client\Model\CommunityEntry
```

Comments on a node, as the requester (anonymous when the anonymous role may).

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommunityApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$community_comments_add_request = new \Exponential\Client\Model\CommunityCommentsAddRequest(); // \Exponential\Client\Model\CommunityCommentsAddRequest

try {
    $result = $apiInstance->communityCommentsAdd($community_comments_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommunityApi->communityCommentsAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **community_comments_add_request** | [**\Exponential\Client\Model\CommunityCommentsAddRequest**](../Model/CommunityCommentsAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CommunityEntry**](../Model/CommunityEntry.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `communityCommentsList()`

```php
communityCommentsList($node_id, $order, $limit, $offset, $if_none_match): \Exponential\Client\Model\CommunityEntries
```

The comments below a node, oldest or newest first.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommunityApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$order = 'oldest'; // string
$limit = 25; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->communityCommentsList($node_id, $order, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommunityApi->communityCommentsList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **order** | **string**|  | [optional] [default to &#39;oldest&#39;] |
| **limit** | **int**|  | [optional] [default to 25] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommunityEntries**](../Model/CommunityEntries.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `communityCommentsModerate()`

```php
communityCommentsModerate($node_id, $community_comments_moderate_request): \Exponential\Client\Model\CommunityEntry
```

Hides or reveals a comment or a review (moderation).

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommunityApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$community_comments_moderate_request = new \Exponential\Client\Model\CommunityCommentsModerateRequest(); // \Exponential\Client\Model\CommunityCommentsModerateRequest

try {
    $result = $apiInstance->communityCommentsModerate($node_id, $community_comments_moderate_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommunityApi->communityCommentsModerate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **community_comments_moderate_request** | [**\Exponential\Client\Model\CommunityCommentsModerateRequest**](../Model/CommunityCommentsModerateRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CommunityEntry**](../Model/CommunityEntry.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `communityPollsResults()`

```php
communityPollsResults($node_id, $if_none_match): \Exponential\Client\Model\CommunityPollResults
```

The votes of a poll per choice; vote with forms.submit.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommunityApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->communityPollsResults($node_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommunityApi->communityPollsResults: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommunityPollResults**](../Model/CommunityPollResults.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `communityReviewsAdd()`

```php
communityReviewsAdd($community_reviews_add_request): \Exponential\Client\Model\CommunityEntry
```

Reviews a product: the fields of the review class, rating 1 to 5.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommunityApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$community_reviews_add_request = new \Exponential\Client\Model\CommunityReviewsAddRequest(); // \Exponential\Client\Model\CommunityReviewsAddRequest

try {
    $result = $apiInstance->communityReviewsAdd($community_reviews_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommunityApi->communityReviewsAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **community_reviews_add_request** | [**\Exponential\Client\Model\CommunityReviewsAddRequest**](../Model/CommunityReviewsAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CommunityEntry**](../Model/CommunityEntry.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `communityReviewsList()`

```php
communityReviewsList($node_id, $limit, $if_none_match): \Exponential\Client\Model\CommunityReviews
```

The reviews of a product, newest first, with the average and the stars.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommunityApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$limit = 25; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->communityReviewsList($node_id, $limit, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommunityApi->communityReviewsList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **limit** | **int**|  | [optional] [default to 25] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommunityReviews**](../Model/CommunityReviews.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
