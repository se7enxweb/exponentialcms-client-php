# # Migration

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**source** | **string** | kernel, site, or the extension it comes from. |
**description** | **string** |  |
**stage** | **string** |  |
**file** | **string** | The file, relative to the root of the installation. |
**state** | **string** | done, pending, not-needed, failed or unknown. |
**detail** | **string** |  |
**changed** | **bool** | The file changed after it was applied. |
**run_id** | **string** | The run that recorded it last. |
**finished_at** | **string** | When that run finished it (ISO 8601). |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
