# Exponential\Client\ObjectsApi

Around a content object: relations both ways, states, sections and the trash.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**objectsRelations()**](ObjectsApi.md#objectsRelations) | **GET** /objects/relations/{objectId} | The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute). |
| [**objectsRelationsAdd()**](ObjectsApi.md#objectsRelationsAdd) | **POST** /objects/relations/{objectId}/drafts/{version}/add | Relates objects to the requester&#39;s own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped. |
| [**objectsRelationsRemove()**](ObjectsApi.md#objectsRelationsRemove) | **POST** /objects/relations/{objectId}/drafts/{version}/remove | Takes common relations off the requester&#39;s own draft, as Remove of the edit form&#39;s related objects; relations from the fields (embed, link, attribute) stay. |
| [**objectsSections()**](ObjectsApi.md#objectsSections) | **GET** /objects/sections | The sections of the installation. |
| [**objectsSectionsAssign()**](ObjectsApi.md#objectsSectionsAssign) | **POST** /objects/sections/{sectionId}/assign | Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does. |
| [**objectsStates()**](ObjectsApi.md#objectsStates) | **GET** /objects/states/{objectId} | The object&#39;s state in each state group. |
| [**objectsStatesSet()**](ObjectsApi.md#objectsStatesSet) | **PUT** /objects/states/{objectId} | Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign. |
| [**objectsTrash()**](ObjectsApi.md#objectsTrash) | **GET** /objects/trash | The trash, newest first, by words in the name. |
| [**objectsTrashPurge()**](ObjectsApi.md#objectsTrashPurge) | **POST** /objects/trash/purge | Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched. |
| [**objectsTrashRestore()**](ObjectsApi.md#objectsTrashRestore) | **POST** /objects/trash/{objectId}/restore | Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does. |


## `objectsRelations()`

```php
objectsRelations($object_id, $direction, $limit, $if_none_match): \Exponential\Client\Model\ObjectsRelations
```

The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$direction = 'both'; // string
$limit = 50; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->objectsRelations($object_id, $direction, $limit, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsRelations: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **direction** | **string**|  | [optional] [default to &#39;both&#39;] |
| **limit** | **int**|  | [optional] [default to 50] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ObjectsRelations**](../Model/ObjectsRelations.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsRelationsAdd()`

```php
objectsRelationsAdd($object_id, $version, $objects_relations_add_request): \Exponential\Client\Model\ObjectsDraftRelations
```

Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int
$objects_relations_add_request = new \Exponential\Client\Model\ObjectsRelationsAddRequest(); // \Exponential\Client\Model\ObjectsRelationsAddRequest

try {
    $result = $apiInstance->objectsRelationsAdd($object_id, $version, $objects_relations_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsRelationsAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |
| **objects_relations_add_request** | [**\Exponential\Client\Model\ObjectsRelationsAddRequest**](../Model/ObjectsRelationsAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\ObjectsDraftRelations**](../Model/ObjectsDraftRelations.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsRelationsRemove()`

```php
objectsRelationsRemove($object_id, $version, $objects_relations_remove_request): \Exponential\Client\Model\ObjectsDraftRelations
```

Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$version = 56; // int
$objects_relations_remove_request = new \Exponential\Client\Model\ObjectsRelationsRemoveRequest(); // \Exponential\Client\Model\ObjectsRelationsRemoveRequest

try {
    $result = $apiInstance->objectsRelationsRemove($object_id, $version, $objects_relations_remove_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsRelationsRemove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **version** | **int**|  | |
| **objects_relations_remove_request** | [**\Exponential\Client\Model\ObjectsRelationsRemoveRequest**](../Model/ObjectsRelationsRemoveRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\ObjectsDraftRelations**](../Model/ObjectsDraftRelations.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsSections()`

```php
objectsSections($if_none_match): \Exponential\Client\Model\ObjectsSections
```

The sections of the installation.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->objectsSections($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsSections: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ObjectsSections**](../Model/ObjectsSections.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsSectionsAssign()`

```php
objectsSectionsAssign($section_id, $objects_sections_assign_request): \Exponential\Client\Model\ObjectsSectionAssigned
```

Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$section_id = 56; // int
$objects_sections_assign_request = new \Exponential\Client\Model\ObjectsSectionsAssignRequest(); // \Exponential\Client\Model\ObjectsSectionsAssignRequest

try {
    $result = $apiInstance->objectsSectionsAssign($section_id, $objects_sections_assign_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsSectionsAssign: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **section_id** | **int**|  | |
| **objects_sections_assign_request** | [**\Exponential\Client\Model\ObjectsSectionsAssignRequest**](../Model/ObjectsSectionsAssignRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\ObjectsSectionAssigned**](../Model/ObjectsSectionAssigned.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsStates()`

```php
objectsStates($object_id, $if_none_match): \Exponential\Client\Model\ObjectsStates
```

The object's state in each state group.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->objectsStates($object_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsStates: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ObjectsStates**](../Model/ObjectsStates.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsStatesSet()`

```php
objectsStatesSet($object_id, $objects_states_set_request): \Exponential\Client\Model\ObjectsStatesSet
```

Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$objects_states_set_request = new \Exponential\Client\Model\ObjectsStatesSetRequest(); // \Exponential\Client\Model\ObjectsStatesSetRequest

try {
    $result = $apiInstance->objectsStatesSet($object_id, $objects_states_set_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsStatesSet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **objects_states_set_request** | [**\Exponential\Client\Model\ObjectsStatesSetRequest**](../Model/ObjectsStatesSetRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\ObjectsStatesSet**](../Model/ObjectsStatesSet.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsTrash()`

```php
objectsTrash($q, $limit, $offset, $if_none_match): \Exponential\Client\Model\ObjectsTrash
```

The trash, newest first, by words in the name.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$q = 'q_example'; // string
$limit = 25; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->objectsTrash($q, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsTrash: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **q** | **string**|  | [optional] |
| **limit** | **int**|  | [optional] [default to 25] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\ObjectsTrash**](../Model/ObjectsTrash.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsTrashPurge()`

```php
objectsTrashPurge($objects_trash_purge_request): \Exponential\Client\Model\ObjectsPurged
```

Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$objects_trash_purge_request = new \Exponential\Client\Model\ObjectsTrashPurgeRequest(); // \Exponential\Client\Model\ObjectsTrashPurgeRequest

try {
    $result = $apiInstance->objectsTrashPurge($objects_trash_purge_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsTrashPurge: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **objects_trash_purge_request** | [**\Exponential\Client\Model\ObjectsTrashPurgeRequest**](../Model/ObjectsTrashPurgeRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\ObjectsPurged**](../Model/ObjectsPurged.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `objectsTrashRestore()`

```php
objectsTrashRestore($object_id, $objects_trash_restore_request): \Exponential\Client\Model\ObjectsRestored
```

Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\ObjectsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$object_id = 56; // int
$objects_trash_restore_request = new \Exponential\Client\Model\ObjectsTrashRestoreRequest(); // \Exponential\Client\Model\ObjectsTrashRestoreRequest

try {
    $result = $apiInstance->objectsTrashRestore($object_id, $objects_trash_restore_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ObjectsApi->objectsTrashRestore: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **object_id** | **int**|  | |
| **objects_trash_restore_request** | [**\Exponential\Client\Model\ObjectsTrashRestoreRequest**](../Model/ObjectsTrashRestoreRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\ObjectsRestored**](../Model/ObjectsRestored.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
