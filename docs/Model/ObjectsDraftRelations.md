# # ObjectsDraftRelations

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**object_id** | **int** |  |
**version** | **int** |  |
**changed** | **int[]** | The ids added or removed. |
**skipped** | **int[]** | Ids left as they were: the object itself, a relation the draft has already (add), or one it does not have (remove). |
**items** | [**\Exponential\Client\Model\ObjectsRelation[]**](ObjectsRelation.md) | The draft&#39;s relations after the change (out), those the requester may read. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
