# # EditorialScheduleSetRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**publish_at** | **\DateTime** | ISO 8601; null or missing: now (a future date the draft carries is set to now). | [optional]
**take_down_at** | **\DateTime** | ISO 8601; missing: left as it is; null: cleared. | [optional]
**publish** | **bool** | Publish the draft through content/publish: it waits for a future publish date. | [optional] [default to false]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
