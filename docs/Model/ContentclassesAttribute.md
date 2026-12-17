# # ContentclassesAttribute

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  |
**identifier** | **string** |  |
**datatype** | **string** |  |
**name** | **string** |  |
**names** | **array<string,string>** | Language code &#x3D;&gt; text; only the languages that have one. |
**description** | **string** |  |
**descriptions** | **array<string,string>** | Language code &#x3D;&gt; text; only the languages that have one. |
**placement** | **int** | The order in the edit form. |
**category** | **string** | The edit form tab (content.ini [ClassAttributeSettings]); null: the default. |
**required** | **bool** |  |
**searchable** | **bool** |  |
**translatable** | **bool** |  |
**information_collector** | **bool** |  |
**in_api** | **bool** | The content API serves the field (not in HiddenFieldList[] or HiddenDatatypeList[], the class in the API). |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
