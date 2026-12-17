# # SearchPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**requested** | **bool** | A search was asked for (false: the empty page). |
**engine** | **string** | kernel (the built-in engine) or ezfind. |
**text** | **string** |  |
**text_shortened** | **bool** |  |
**failed** | **bool** | The engine could not run the search. |
**total** | **int** |  |
**offset** | **int** |  |
**limit** | **int** | Hits per page. |
**sort** | **string** | The sort order in effect (name_asc, modified_desc, ...). |
**sorts** | **string[]** | The sort orders the engine offers, in the order of the filter bar. |
**has_filters** | **bool** |  |
**query** | **string** | This search as view parameters without the page: the suffix of the pager&#39;s addresses. |
**chips** | [**\Exponential\Client\Model\SearchPageLink[]**](SearchPageLink.md) | The active filters, each linking to the search without it. |
**spellcheck** | [**\Exponential\Client\Model\SearchPageLink**](SearchPageLink.md) |  |
**subtrees** | **int[]** | The node ids the search is limited to by the request. |
**class_groups** | [**\Exponential\Client\Model\SearchPageClassGroup[]**](SearchPageClassGroup.md) | The content type filter as the site&#39;s search page offers it ([SiteSearchSuggestSettings] ExcludeClasses, IncludeClasses; classes without hits left out where the engine counts them). |
**hits** | [**\Exponential\Client\Model\SearchPageHit[]**](SearchPageHit.md) |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
