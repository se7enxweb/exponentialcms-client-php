# # AccessNode

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**node_id** | **int** | The node asked for. |
**read** | **bool** | Read it (content/read with its limitations). |
**edit** | **bool** | Edit its content (content/edit). |
**remove** | **bool** | Remove it (content/remove). |
**hide** | **bool** | Hide and reveal it (content/hide). |
**move** | **bool** | Move it away (content/move; where to is checked per target). |
**add_location** | **bool** | Place its content at one more location. |
**remove_location** | **bool** | Remove this location of its content. |
**create** | **bool** | Create something below it: true exactly when createClasses is not empty. |
**create_classes** | **string[]** | The identifiers of the classes the requester may create below it (content/create with its class and parent class limitations); empty when none. |
**edit_languages** | **string[]** | The locales of the translations of its content the requester may edit (eng-GB ...). |
**create_languages** | **string[]** | The locales the requester may add a translation of its content in. |
**diff** | **bool** | Compare the versions of its content (content/diff). |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
