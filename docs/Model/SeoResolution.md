# # SeoResolution

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**path** | **string** | The address asked for, normalized. |
**kind** | **string** |  |
**status** | **int** | The HTTP status the site answers: 200, 301, 302, 303, 307, 308, 403 or 404. |
**location** | **string** | redirect: the target, an address of the site (leading slash) or a full URL. |
**node_id** | **int** |  |
**content_id** | **int** |  |
**class_identifier** | **string** |  |
**canonical** | **string** | content: the main address of the location (leading slash). |
**kernel_error** | **int** | The kernel error the site shows for the address (eZError kernel numbers): 1 access denied (forbidden), 3 not available (no such location), 20 module not found (nothing at the address); null for every other answer. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
