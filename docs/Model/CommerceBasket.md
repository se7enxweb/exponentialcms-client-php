# # CommerceBasket

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**token** | **string** | Only from commerce.basket.create for an anonymous client: send it back in the header X-Exponential-Basket. |
**currency** | **string** |  |
**lines** | [**\Exponential\Client\Model\CommerceLine[]**](CommerceLine.md) |  |
**vat** | [**\Exponential\Client\Model\CommerceVatGroup[]**](CommerceVatGroup.md) |  |
**totals** | [**\Exponential\Client\Model\CommerceTotals**](CommerceTotals.md) |  |
**vat_known** | **bool** | The VAT is known (a dynamic VAT needs the buyer&#39;s country). |
**checkout_order_id** | **int** | The temporary order of a running checkout. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
