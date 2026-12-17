# # WebhooksSecret

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  |
**secret** | **string** | The new signing secret, shown this once and never again. |
**grace_until** | **string** | ISO 8601: until then every delivery is signed with the old secret too (two sha256&#x3D; values); null: the old secret is gone now. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
