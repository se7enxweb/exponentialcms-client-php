# # RichTextLink

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**url_id** | **int** | The url_id of the link: an entry of the table of external addresses. |
**url** | **string** | The external address as stored, as data: http, https, mailto, tel or relative; null for any other scheme and for //host. Link with href. |
**node_id** | **int** | The node the link names (node_id), or the node of the content the reader may read. |
**object_id** | **int** | The content object the link names (object_id), or the one of the node the reader may read. |
**node_remote_id** | **string** | The remote id of the node (as stored, or of the node the reader may read). |
**object_remote_id** | **string** | The remote id of the content object (as stored, or of the content the reader may read). |
**href** | **string** | The address the site links to; null when the reader may not read the content, it does not exist, or the address is unsafe. |
**anchor** | **string** | The anchor of the link (anchor_name), already added to href after a #. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
