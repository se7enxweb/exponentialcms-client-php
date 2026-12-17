# Exponential\Client\WorkflowsApi

Workflows with their events and triggers, and the workflow processes with what each waits for; cancel a waiting process.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**workflowsGet()**](WorkflowsApi.md#workflowsGet) | **GET** /workflows/definitions/{id} | One workflow with its events in order and the triggers that start it. |
| [**workflowsList()**](WorkflowsApi.md#workflowsList) | **GET** /workflows/definitions | The workflows, by name, with their groups and how many events each has. |
| [**workflowsProcess()**](WorkflowsApi.md#workflowsProcess) | **GET** /workflows/processes/{id} | One workflow process and what it waits for. |
| [**workflowsProcesses()**](WorkflowsApi.md#workflowsProcesses) | **GET** /workflows/processes | The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list. |
| [**workflowsProcessesCancel()**](WorkflowsApi.md#workflowsProcessesCancel) | **POST** /workflows/processes/{id}/cancel | Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published. |
| [**workflowsTriggers()**](WorkflowsApi.md#workflowsTriggers) | **GET** /workflows/triggers | Every trigger: the operation, before or after it, in words, and the workflow it starts. |


## `workflowsGet()`

```php
workflowsGet($id, $if_none_match): \Exponential\Client\Model\WorkflowsDetail
```

One workflow with its events in order and the triggers that start it.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->workflowsGet($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->workflowsGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WorkflowsDetail**](../Model/WorkflowsDetail.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `workflowsList()`

```php
workflowsList($group_id, $if_none_match): \Exponential\Client\Model\WorkflowsList
```

The workflows, by name, with their groups and how many events each has.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$group_id = 56; // int | Only the workflows of this group.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->workflowsList($group_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->workflowsList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **group_id** | **int**| Only the workflows of this group. | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WorkflowsList**](../Model/WorkflowsList.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `workflowsProcess()`

```php
workflowsProcess($id, $if_none_match): \Exponential\Client\Model\WorkflowsProcess
```

One workflow process and what it waits for.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->workflowsProcess($id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->workflowsProcess: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WorkflowsProcess**](../Model/WorkflowsProcess.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `workflowsProcesses()`

```php
workflowsProcesses($status, $limit, $offset, $if_none_match): \Exponential\Client\Model\WorkflowsProcesses
```

The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$status = 'waiting'; // string
$limit = 25; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->workflowsProcesses($status, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->workflowsProcesses: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **status** | **string**|  | [optional] [default to &#39;waiting&#39;] |
| **limit** | **int**|  | [optional] [default to 25] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WorkflowsProcesses**](../Model/WorkflowsProcesses.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `workflowsProcessesCancel()`

```php
workflowsProcessesCancel($id): \Exponential\Client\Model\WorkflowsCancelled
```

Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 56; // int

try {
    $result = $apiInstance->workflowsProcessesCancel($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->workflowsProcessesCancel: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\WorkflowsCancelled**](../Model/WorkflowsCancelled.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `workflowsTriggers()`

```php
workflowsTriggers($if_none_match): \Exponential\Client\Model\WorkflowsTriggers
```

Every trigger: the operation, before or after it, in words, and the workflow it starts.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\WorkflowsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->workflowsTriggers($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling WorkflowsApi->workflowsTriggers: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\WorkflowsTriggers**](../Model/WorkflowsTriggers.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
