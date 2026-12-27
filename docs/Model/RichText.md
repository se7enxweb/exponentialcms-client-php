# # RichText

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**html** | **string** | Rendered HTML, as the site shows it. |
**text** | **string** | Plain text. |
**xml** | **string** | The stored XML. |
**links** | [**\Exponential\Client\Model\RichTextLink[]**](RichTextLink.md) | Every link of the stored XML, in the order of the document, with the address the site links to (resolved with the reader&#39;s rights; at most 500 links are resolved, the others have href null). The same as RichText.links in GraphQL. |
**custom_tags** | [**\Exponential\Client\Model\RichTextCustomTag[]**](RichTextCustomTag.md) | The custom tags of the stored XML as data, in the order of the document. The same as RichText.customTags in GraphQL. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
