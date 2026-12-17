# # WorkflowsProcess

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  |
**status** | [**\Exponential\Client\Model\WorkflowsStatus**](WorkflowsStatus.md) |  |
**content_id** | **int** |  |
**version** | **int** |  |
**content_name** | **string** | null: the content is gone or the requester may not read it. |
**content_exists** | **bool** |  |
**user_id** | **int** |  |
**user_name** | **string** |  |
**workflow_id** | **int** |  |
**workflow_name** | **string** |  |
**step** | [**\Exponential\Client\Model\WorkflowsStep**](WorkflowsStep.md) |  |
**created** | **\DateTime** |  |
**modified** | **\DateTime** |  |
**stuck** | **bool** | Not ended and idle for more than a day. |
**approval_item_id** | **int** | The collaboration item of an approval it waits in. |
**waiting_for** | **string** |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
