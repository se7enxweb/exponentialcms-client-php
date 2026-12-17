# # CommerceCheckout

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**status** | **string** | review: the temporary order waits for confirm; placed: the order is complete; payment: a payment gateway takes over; cancelled: the checkout stopped. |
**order_id** | **int** |  |
**account** | [**\Exponential\Client\Model\CommerceAccount**](CommerceAccount.md) |  |
**lines** | [**\Exponential\Client\Model\CommerceLine[]**](CommerceLine.md) |  |
**order_items** | [**\Exponential\Client\Model\CommerceOrderItem[]**](CommerceOrderItem.md) |  |
**total_inc_vat** | **float** |  |
**total_ex_vat** | **float** |  |
**currency** | **string** |  |
**redirect_url** | **string** | Where the buyer pays, when the gateway gives one. |
**message** | **string** |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
