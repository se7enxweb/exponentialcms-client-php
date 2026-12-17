# # FormsDefinition

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**node_id** | **int** |  |
**object_id** | **int** |  |
**name** | **string** |  |
**class_identifier** | **string** |  |
**collector_type** | **string** | collect.ini: feedback, poll, form ... |
**anonymous** | **bool** | Anonymous users may submit it. |
**handling** | **string** | unique: one submission per user; overwrite: a new one replaces it. |
**api_submittable** | **bool** | false: a required field of the form is hidden by graphql.ini (HiddenFieldList[], HiddenDatatypeList[]), so the API cannot submit it; formsSubmit answers 409 not_api_submittable. |
**fields** | [**\Exponential\Client\Model\FormsField[]**](FormsField.md) |  |
**schema** | **object** | The JSON Schema (draft 2020-12) of the values of a submission. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
