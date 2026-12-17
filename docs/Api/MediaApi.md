# Exponential\Client\MediaApi

Images and files for front ends: the alias catalogue, srcset and focal point of an image, file metadata.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**mediaAliases()**](MediaApi.md#mediaAliases) | **GET** /media/aliases | The image aliases of the site: sizes, filters and the formats it negotiates. |
| [**mediaFocalPointSet()**](MediaApi.md#mediaFocalPointSet) | **POST** /media/images/{contentId}/{attribute}/focal-point | Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester. |
| [**mediaImage()**](MediaApi.md#mediaImage) | **GET** /media/images/{contentId}/{attribute} | An image field: its variations, a srcset, the focal point and crop, the alternative text. |
| [**mediaMetadata()**](MediaApi.md#mediaMetadata) | **GET** /media/files/{contentId}/{attribute} | An image or file field: name, type, size, dimensions, PDF pages and EXIF without position. |
| [**mediaUploadCommit()**](MediaApi.md#mediaUploadCommit) | **POST** /media/uploads/{uploadId}/commit | Writes a received and checked upload into its field of the draft (the draft is not published). |
| [**mediaUploadSign()**](MediaApi.md#mediaUploadSign) | **POST** /media/uploads | A short-lived signed address to send one file to, for a file field of a draft of the requester. |
| [**mediaUploadStatus()**](MediaApi.md#mediaUploadStatus) | **GET** /media/uploads/{uploadId} | An upload of the requester: received, refused with the reason, committed. |


## `mediaAliases()`

```php
mediaAliases($if_none_match): \Exponential\Client\Model\MediaAliases
```

The image aliases of the site: sizes, filters and the formats it negotiates.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MediaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->mediaAliases($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MediaApi->mediaAliases: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\MediaAliases**](../Model/MediaAliases.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mediaFocalPointSet()`

```php
mediaFocalPointSet($content_id, $attribute, $media_focal_point_set_request): \Exponential\Client\Model\MediaFocalPointResult
```

Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MediaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$content_id = 56; // int
$attribute = 'attribute_example'; // string
$media_focal_point_set_request = new \Exponential\Client\Model\MediaFocalPointSetRequest(); // \Exponential\Client\Model\MediaFocalPointSetRequest

try {
    $result = $apiInstance->mediaFocalPointSet($content_id, $attribute, $media_focal_point_set_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MediaApi->mediaFocalPointSet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **content_id** | **int**|  | |
| **attribute** | **string**|  | |
| **media_focal_point_set_request** | [**\Exponential\Client\Model\MediaFocalPointSetRequest**](../Model/MediaFocalPointSetRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\MediaFocalPointResult**](../Model/MediaFocalPointResult.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mediaImage()`

```php
mediaImage($content_id, $attribute, $language, $aliases, $if_none_match): \Exponential\Client\Model\MediaImage
```

An image field: its variations, a srcset, the focal point and crop, the alternative text.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MediaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$content_id = 56; // int
$attribute = 'attribute_example'; // string
$language = 'language_example'; // string
$aliases = array('aliases_example'); // string[] | The aliases to answer (default: every alias of AliasList[]).
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->mediaImage($content_id, $attribute, $language, $aliases, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MediaApi->mediaImage: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **content_id** | **int**|  | |
| **attribute** | **string**|  | |
| **language** | **string**|  | [optional] |
| **aliases** | [**string[]**](../Model/string.md)| The aliases to answer (default: every alias of AliasList[]). | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\MediaImage**](../Model/MediaImage.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mediaMetadata()`

```php
mediaMetadata($content_id, $attribute, $language, $if_none_match): \Exponential\Client\Model\MediaMetadata
```

An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MediaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$content_id = 56; // int
$attribute = 'attribute_example'; // string
$language = 'language_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->mediaMetadata($content_id, $attribute, $language, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MediaApi->mediaMetadata: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **content_id** | **int**|  | |
| **attribute** | **string**|  | |
| **language** | **string**|  | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\MediaMetadata**](../Model/MediaMetadata.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mediaUploadCommit()`

```php
mediaUploadCommit($upload_id, $media_upload_commit_request): \Exponential\Client\Model\MediaUpload
```

Writes a received and checked upload into its field of the draft (the draft is not published).

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MediaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$upload_id = 'upload_id_example'; // string
$media_upload_commit_request = new \Exponential\Client\Model\MediaUploadCommitRequest(); // \Exponential\Client\Model\MediaUploadCommitRequest

try {
    $result = $apiInstance->mediaUploadCommit($upload_id, $media_upload_commit_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MediaApi->mediaUploadCommit: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **upload_id** | **string**|  | |
| **media_upload_commit_request** | [**\Exponential\Client\Model\MediaUploadCommitRequest**](../Model/MediaUploadCommitRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\MediaUpload**](../Model/MediaUpload.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mediaUploadSign()`

```php
mediaUploadSign($media_upload_sign_request): \Exponential\Client\Model\MediaUploadSigned
```

A short-lived signed address to send one file to, for a file field of a draft of the requester.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MediaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$media_upload_sign_request = new \Exponential\Client\Model\MediaUploadSignRequest(); // \Exponential\Client\Model\MediaUploadSignRequest

try {
    $result = $apiInstance->mediaUploadSign($media_upload_sign_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MediaApi->mediaUploadSign: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **media_upload_sign_request** | [**\Exponential\Client\Model\MediaUploadSignRequest**](../Model/MediaUploadSignRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\MediaUploadSigned**](../Model/MediaUploadSigned.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `mediaUploadStatus()`

```php
mediaUploadStatus($upload_id, $if_none_match): \Exponential\Client\Model\MediaUpload
```

An upload of the requester: received, refused with the reason, committed.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\MediaApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$upload_id = 'upload_id_example'; // string
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->mediaUploadStatus($upload_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling MediaApi->mediaUploadStatus: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **upload_id** | **string**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\MediaUpload**](../Model/MediaUpload.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
