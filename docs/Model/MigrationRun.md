# # MigrationRun

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**state** | **string** |  |
**started_at** | **string** |  |
**finished_at** | **string** |  |
**run_by** | **string** | Who ran it: cli or web, and the system user. |
**environment** | **string** |  |
**caption_before** | **string** | The caption taken before the run. |
**caption_after** | **string** |  |
**commit_id** | **string** |  |
**tag_name** | **string** |  |
**push_state** | **string** |  |
**message** | **string** |  |
**migrations** | [**\Exponential\Client\Model\MigrationRunEntry[]**](MigrationRunEntry.md) | The migrations the run wrote (only when one run is asked for: migrationRun). |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
