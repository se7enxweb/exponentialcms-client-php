# # ContentclassesClass

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  |
**identifier** | **string** |  |
**remote_id** | **string** |  |
**name** | **string** |  |
**names** | **array<string,string>** | Language code &#x3D;&gt; text; only the languages that have one. |
**description** | **string** |  |
**descriptions** | **array<string,string>** | Language code &#x3D;&gt; text; only the languages that have one. |
**groups** | [**\Exponential\Client\Model\ContentclassesGroupRef[]**](ContentclassesGroupRef.md) |  |
**container** | **bool** |  |
**always_available** | **bool** |  |
**initial_language** | **string** |  |
**object_name_pattern** | **string** | As stored, e.g. &lt;short_title|title&gt;. |
**url_alias_pattern** | **string** | As stored; empty: the object name pattern. |
**sort_field** | **string** | The default sort of the children of a new node; null: a number this installation does not know. |
**sort_order** | **string** |  |
**object_count** | **int** |  |
**in_api** | **bool** |  |
**creator_id** | **int** |  |
**modifier_id** | **int** |  |
**created** | **\DateTime** |  |
**modified** | **\DateTime** |  |
**draft** | [**\Exponential\Client\Model\ContentclassesDraft**](ContentclassesDraft.md) |  |
**attributes** | [**\Exponential\Client\Model\ContentclassesAttribute[]**](ContentclassesAttribute.md) |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
