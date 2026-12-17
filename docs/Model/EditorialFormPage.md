# # EditorialFormPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**locked** | **bool** | Another user holds the edit lock (content.ini [EditLockSettings]): the page shows the lock instead of the form, so a client leaves it to the PHP design. |
**blocks** | [**\Exponential\Client\Model\EditorialFormPageBlocksInner[]**](EditorialFormPageBlocksInner.md) |  |
**stylesheet_files** | **string[]** | The design stylesheets the blocks require, in order. |
**script_files** | **string[]** | The design scripts the blocks require, in order. |
**stylesheets** | **string[]** | stylesheetFiles packed: the addresses to link. |
**scripts** | **string[]** | scriptFiles packed: the addresses to load. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
