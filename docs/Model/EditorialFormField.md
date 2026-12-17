# # EditorialFormField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  |
**class_attribute_id** | **int** |  |
**identifier** | **string** |  |
**name** | **string** | The class attribute&#39;s name in the site&#39;s locale. |
**description** | **string** |  |
**datatype** | **string** |  |
**category** | **string** | The class attribute&#39;s category (empty: the default one). |
**required** | **bool** |  |
**information_collector** | **bool** |  |
**can_translate** | **bool** |  |
**grouped_input** | **bool** | The datatype&#39;s edit template has several inputs (a fieldset with a legend). |
**hidden** | **bool** | graphql.ini hides the field: no value is answered, and a client leaves the form to the PHP design. |
**data_text** | **string** |  |
**data_int** | **int** |  |
**data_float** | **float** |  |
**account** | [**\Exponential\Client\Model\EditorialFormFieldAccount**](EditorialFormFieldAccount.md) |  |
**settings** | [**\Exponential\Client\Model\EditorialFormFieldSettings**](EditorialFormFieldSettings.md) |  |
**state** | **object** | What the datatype&#39;s edit template reads beyond the stored columns (expApiFormFieldState); null: the datatype answers none. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
