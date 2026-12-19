# # OperationProblem

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **string** |  |
**title** | **string** |  |
**status** | **int** |  |
**detail** | **string** |  | [optional]
**code** | **string** |  |
**request_id** | **string** |  | [optional]
**errors** | [**\Exponential\Client\Model\OperationProblemErrorsInner[]**](OperationProblemErrorsInner.md) | With code invalid (and some others): what failed, as sentences or as field and message. | [optional]
**current_version** | **int** | With code conflict of a publish with expectedVersion: the version published now. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
