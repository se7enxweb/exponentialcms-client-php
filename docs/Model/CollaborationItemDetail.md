# # CollaborationItemDetail

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  |
**type** | **string** |  |
**type_name** | **string** |  |
**state** | **string** |  |
**title** | **string** |  |
**object_id** | **int** |  |
**version** | **int** |  |
**author_id** | **int** |  |
**author_name** | **string** | The name of the user who started the item. |
**is_creator** | **bool** |  |
**is_approver** | **bool** |  |
**unread** | **bool** | Not opened since it changed, or messages of others not read. |
**unread_messages** | **int** |  |
**message_count** | **int** |  |
**group_id** | **int** | The requester&#39;s group the item is filed in (0: none). |
**group_title** | **string** |  |
**created** | **string** | ISO 8601. |
**modified** | **string** | ISO 8601. |
**is_participant** | **bool** | false: a filter of collaboration/item/access let the requester in. |
**participants** | [**\Exponential\Client\Model\CollaborationParticipant[]**](CollaborationParticipant.md) |  |
**messages** | [**\Exponential\Client\Model\CollaborationMessage[]**](CollaborationMessage.md) | Oldest first. |
**message_total** | **int** |  |
**message_offset** | **int** |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
