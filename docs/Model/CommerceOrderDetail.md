# # CommerceOrderDetail

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  |
**order_nr** | **int** |  |
**created** | **string** |  |
**status** | **string** |  |
**status_modified** | **string** |  |
**archived** | **bool** |  |
**currency** | **string** |  |
**total_inc_vat** | **float** |  |
**total_ex_vat** | **float** |  |
**lines** | [**\Exponential\Client\Model\CommerceLine[]**](CommerceLine.md) |  |
**order_items** | [**\Exponential\Client\Model\CommerceOrderItem[]**](CommerceOrderItem.md) |  |
**history** | [**\Exponential\Client\Model\CommerceStatusChange[]**](CommerceStatusChange.md) | The status changes, newest first. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
