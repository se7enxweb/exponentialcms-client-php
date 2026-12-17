# # WebhooksReplayRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**delivery** | **string** | One delivery (X-Exponential-Delivery). | [optional]
**endpoint** | **string** | With from and to: the deliveries of this end point. | [optional]
**from** | **\DateTime** | ISO 8601, inclusive. | [optional]
**to** | **\DateTime** | ISO 8601, inclusive; at most 7 days after from. | [optional]
**result** | **string** | Which deliveries of the range, by their last attempt. | [optional] [default to 'gave-up']

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
