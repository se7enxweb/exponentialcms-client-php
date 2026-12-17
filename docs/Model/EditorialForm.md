# # EditorialForm

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**object_id** | **int** |  |
**version** | **int** |  |
**language** | **string** |  |
**language_name** | **string** | The language&#39;s international name, as the form&#39;s language line shows it. |
**initial_language** | **string** |  |
**object_name** | **string** |  |
**class_identifier** | **string** |  |
**class_name** | **string** |  |
**class_description** | **string** |  |
**categories** | [**\Exponential\Client\Model\EditorialFormCategories**](EditorialFormCategories.md) |  |
**additional_templates** | **string[]** | content.ini [EditSettings] AdditionalTemplates: the templates the form includes before its fields. |
**form_token** | **string** | The session&#39;s form token (ezxform_token), null without the form token extension. |
**redirect_after** | **string** | The session&#39;s LastAccessesURI: where the kernel goes after publish or discard. |
**fields** | [**\Exponential\Client\Model\EditorialFormField[]**](EditorialFormField.md) |  |
**page** | [**\Exponential\Client\Model\EditorialFormPage**](EditorialFormPage.md) |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
