# # LinksDetail

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  |
**url** | **string** |  |
**valid** | **bool** | false: the link check (or an editor) found it broken. |
**last_checked** | **string** | ISO 8601; null: never checked. |
**modified** | **string** | ISO 8601: the last change of the address or its state. |
**usages** | [**\Exponential\Client\Model\LinksUsage[]**](LinksUsage.md) | Published versions that link to it, of content the requester may read. |
**hidden_usages** | **int** | Uses in content the requester may not read. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
