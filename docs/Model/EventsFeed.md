# # EventsFeed

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**events** | [**\Exponential\Client\Model\EventsEvent[]**](EventsEvent.md) |  |
**position** | **string** | Where the next request starts (after&#x3D;). |
**lost** | **bool** | The cursor was older than the journal files kept: events between were lost. |
**more** | **bool** | More events wait after position: ask again at once. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
