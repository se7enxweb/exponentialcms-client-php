# # SearchResults

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **string** |  |
**total** | **int** |  |
**offset** | **int** |  |
**limit** | **int** |  |
**engine** | **string** | kernel (the built-in engine) or solr (ezfind). |
**hits** | [**\Exponential\Client\Model\SearchHit[]**](SearchHit.md) |  |
**facets** | [**\Exponential\Client\Model\SearchFacet[]**](SearchFacet.md) |  |
**facets_exact** | **bool** | false when the kernel engine counted only the first FacetScanLimit hits. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
