# # ViewResolution

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**path** | **string** | The address asked for, normalized, without its view parameters; for nodeId the address of the location. |
**kind** | **string** |  |
**status** | **int** | The HTTP status the site answers: 200, 301, 302, 303, 307, 308, 403 or 404. |
**location** | **string** | redirect: the target, an address of the site (leading slash, with the view parameters) or a full URL. |
**siteaccess** | **string** | The siteaccess the answer was made in (its aliases, override.ini and designs). |
**node** | [**\Exponential\Client\Model\ViewNode**](ViewNode.md) |  |
**view_mode** | **string** |  |
**override** | [**\Exponential\Client\Model\ViewOverride**](ViewOverride.md) |  |
**template** | [**\Exponential\Client\Model\ViewTemplate**](ViewTemplate.md) |  |
**view_parameters** | [**array<string,\Exponential\Client\Model\ViewResolutionViewParametersValue>**](ViewResolutionViewParametersValue.md) | The view parameters of the address, /(offset)/10 as {\&quot;offset\&quot;:10}. |
**kernel_error** | **int** | The kernel error the site shows for the address (eZError kernel numbers), so a front end can draw the same error page: 1 access denied (forbidden), 3 not available (no such location), 20 module not found (nothing at the address; the site names the first part of the address). Null for content, redirects, modules, and the notFound answers the site does not show as one of these (a hidden location, a class the contract does not show). | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
