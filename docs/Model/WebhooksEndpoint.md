# # WebhooksEndpoint

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  |
**url** | **string** | Scheme, host and path; the query and user part are not shown. |
**events** | **string[]** |  |
**site_accesses** | **string[]** |  |
**classes** | **string[]** |  |
**subtrees** | **int[]** |  |
**payload** | **string** |  |
**delivery** | **string** |  |
**enabled** | **bool** |  |
**secret_set** | **bool** | The signing secret is stored (Setup &gt; Secrets); never the secret. |
**problem** | **string** | Why the end point gets nothing; null when it works. |
**warnings** | **string[]** |  |
**waiting** | **int** |  |
**failed** | **int** |  |
**last_result** | **string** |  |
**last_time** | **string** |  |
**source** | **string** | ini: set in graphql.ini; table: kept in the database (exp_webhook_endpoint). |
**read_only** | **bool** | An end point of graphql.ini: webhooks.update and webhooks.delete refuse it (ini_endpoint); exp:graphql:webhooks --import moves it into the table. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
