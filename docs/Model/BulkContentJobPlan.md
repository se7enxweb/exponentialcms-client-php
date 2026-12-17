# # BulkContentJobPlan

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **string** |  |
**description** | **string** |  |
**nodes** | **int** | The nodes the operation touches. |
**default_mode** | **string** | What the admin would do ([ContentJobSettings] SynchronousLimit); the API always runs a job. |
**now_allowed** | **bool** |  |
**locks** | [**\Exponential\Client\Model\BulkContentJobLock[]**](BulkContentJobLock.md) |  |
**locked_by** | **string** | The job that holds one of the locks now: the job would be refused. |
**params** | **object** | Free form: the parameters or result of the job type. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
