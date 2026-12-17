# # WebhooksUpdateRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**url** | **string** | http:// or https:// with a host, no user or password. | [optional]
**events** | **string[]** | The events it wants (webhooks.eventKinds); none: every content event. | [optional]
**site_accesses** | **string[]** | Only events of these siteaccesses; none: all. | [optional]
**classes** | **string[]** | Only events of these class identifiers; none: all but the excluded ones. | [optional]
**subtrees** | **int[]** | Only events below these node ids. | [optional]
**delivery** | **string** |  | [optional]
**enabled** | **bool** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
