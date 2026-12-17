# Exponential\Client\CommerceApi

The shop: products with prices and options, and the customer&#39;s own orders.

All URIs are relative to http://localhost, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**commerceBasketAdd()**](CommerceApi.md#commerceBasketAdd) | **POST** /commerce/basket/lines | Puts a product into the basket, with its options, as the shop&#39;s add-to-basket does (workflows included). |
| [**commerceBasketCreate()**](CommerceApi.md#commerceBasketCreate) | **POST** /commerce/basket | A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs. |
| [**commerceBasketGet()**](CommerceApi.md#commerceBasketGet) | **GET** /commerce/basket | The basket with its lines, VAT per rate, shipping and totals. |
| [**commerceBasketRemove()**](CommerceApi.md#commerceBasketRemove) | **DELETE** /commerce/basket/lines/{lineId} | Removes a line. |
| [**commerceBasketUpdate()**](CommerceApi.md#commerceBasketUpdate) | **PATCH** /commerce/basket/lines/{lineId} | Sets the quantity of a line (0 removes it), or its options (the line is put in again with them). |
| [**commerceCheckoutCancel()**](CommerceApi.md#commerceCheckoutCancel) | **POST** /commerce/checkout/cancel | Drops the temporary order: the basket is the buyer&#39;s again. |
| [**commerceCheckoutConfirm()**](CommerceApi.md#commerceCheckoutConfirm) | **POST** /commerce/checkout/confirm | Runs the shop&#39;s checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback. |
| [**commerceCheckoutStart()**](CommerceApi.md#commerceCheckoutStart) | **POST** /commerce/checkout | Makes the temporary order of the basket with the buyer&#39;s account and address, and the shop&#39;s confirm step (shipping, discounts): nothing is charged. |
| [**commerceOrder()**](CommerceApi.md#commerceOrder) | **GET** /commerce/orders/{orderId} | One of the requester&#39;s orders with its lines, extra items and status history. |
| [**commerceOrders()**](CommerceApi.md#commerceOrders) | **GET** /commerce/orders | The requester&#39;s orders, newest first (archived ones too). |
| [**commerceProduct()**](CommerceApi.md#commerceProduct) | **GET** /commerce/products/{nodeId} | One product with its price, fields and the options a buyer chooses. |
| [**commerceProducts()**](CommerceApi.md#commerceProducts) | **GET** /commerce/products | Products below a node (all products by default), by name or newest first, or by words in name, number and description. |
| [**commerceWishlistAdd()**](CommerceApi.md#commerceWishlistAdd) | **POST** /commerce/wishlist/items | Puts a product on the wish list (once). |
| [**commerceWishlistGet()**](CommerceApi.md#commerceWishlistGet) | **GET** /commerce/wishlist | The requester&#39;s wish list with the products&#39; prices now. |
| [**commerceWishlistRemove()**](CommerceApi.md#commerceWishlistRemove) | **DELETE** /commerce/wishlist/items/{itemId} | Takes an item off the wish list. |


## `commerceBasketAdd()`

```php
commerceBasketAdd($commerce_basket_add_request): \Exponential\Client\Model\CommerceBasket
```

Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$commerce_basket_add_request = new \Exponential\Client\Model\CommerceBasketAddRequest(); // \Exponential\Client\Model\CommerceBasketAddRequest

try {
    $result = $apiInstance->commerceBasketAdd($commerce_basket_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceBasketAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **commerce_basket_add_request** | [**\Exponential\Client\Model\CommerceBasketAddRequest**](../Model/CommerceBasketAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CommerceBasket**](../Model/CommerceBasket.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceBasketCreate()`

```php
commerceBasketCreate(): \Exponential\Client\Model\CommerceBasket
```

A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->commerceBasketCreate();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceBasketCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\Exponential\Client\Model\CommerceBasket**](../Model/CommerceBasket.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceBasketGet()`

```php
commerceBasketGet($if_none_match): \Exponential\Client\Model\CommerceBasket
```

The basket with its lines, VAT per rate, shipping and totals.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->commerceBasketGet($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceBasketGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommerceBasket**](../Model/CommerceBasket.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceBasketRemove()`

```php
commerceBasketRemove($line_id): \Exponential\Client\Model\CommerceBasket
```

Removes a line.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$line_id = 56; // int

try {
    $result = $apiInstance->commerceBasketRemove($line_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceBasketRemove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **line_id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\CommerceBasket**](../Model/CommerceBasket.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceBasketUpdate()`

```php
commerceBasketUpdate($line_id, $commerce_basket_update_request): \Exponential\Client\Model\CommerceBasket
```

Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$line_id = 56; // int
$commerce_basket_update_request = new \Exponential\Client\Model\CommerceBasketUpdateRequest(); // \Exponential\Client\Model\CommerceBasketUpdateRequest

try {
    $result = $apiInstance->commerceBasketUpdate($line_id, $commerce_basket_update_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceBasketUpdate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **line_id** | **int**|  | |
| **commerce_basket_update_request** | [**\Exponential\Client\Model\CommerceBasketUpdateRequest**](../Model/CommerceBasketUpdateRequest.md)|  | [optional] |

### Return type

[**\Exponential\Client\Model\CommerceBasket**](../Model/CommerceBasket.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceCheckoutCancel()`

```php
commerceCheckoutCancel(): \Exponential\Client\Model\CommerceBasket
```

Drops the temporary order: the basket is the buyer's again.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->commerceCheckoutCancel();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceCheckoutCancel: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\Exponential\Client\Model\CommerceBasket**](../Model/CommerceBasket.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceCheckoutConfirm()`

```php
commerceCheckoutConfirm(): \Exponential\Client\Model\CommerceCheckout
```

Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->commerceCheckoutConfirm();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceCheckoutConfirm: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\Exponential\Client\Model\CommerceCheckout**](../Model/CommerceCheckout.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceCheckoutStart()`

```php
commerceCheckoutStart($commerce_checkout_start_request): \Exponential\Client\Model\CommerceCheckout
```

Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$commerce_checkout_start_request = new \Exponential\Client\Model\CommerceCheckoutStartRequest(); // \Exponential\Client\Model\CommerceCheckoutStartRequest

try {
    $result = $apiInstance->commerceCheckoutStart($commerce_checkout_start_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceCheckoutStart: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **commerce_checkout_start_request** | [**\Exponential\Client\Model\CommerceCheckoutStartRequest**](../Model/CommerceCheckoutStartRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CommerceCheckout**](../Model/CommerceCheckout.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceOrder()`

```php
commerceOrder($order_id, $if_none_match): \Exponential\Client\Model\CommerceOrderDetail
```

One of the requester's orders with its lines, extra items and status history.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$order_id = 56; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->commerceOrder($order_id, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceOrder: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **order_id** | **int**|  | |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommerceOrderDetail**](../Model/CommerceOrderDetail.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceOrders()`

```php
commerceOrders($limit, $offset, $if_none_match): \Exponential\Client\Model\CommerceOrders
```

The requester's orders, newest first (archived ones too).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$limit = 25; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->commerceOrders($limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceOrders: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **int**|  | [optional] [default to 25] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommerceOrders**](../Model/CommerceOrders.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceProduct()`

```php
commerceProduct($node_id, $currency, $if_none_match): \Exponential\Client\Model\CommerceProductDetail
```

One product with its price, fields and the options a buyer chooses.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$node_id = 56; // int
$currency = 'currency_example'; // string | Also the price in this currency (ISO 4217), by the currency table.
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->commerceProduct($node_id, $currency, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceProduct: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **node_id** | **int**|  | |
| **currency** | **string**| Also the price in this currency (ISO 4217), by the currency table. | [optional] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommerceProductDetail**](../Model/CommerceProductDetail.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceProducts()`

```php
commerceProducts($parent_node_id, $q, $sort, $currency, $limit, $offset, $if_none_match): \Exponential\Client\Model\CommerceProducts
```

Products below a node (all products by default), by name or newest first, or by words in name, number and description.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$parent_node_id = 1; // int
$q = 'q_example'; // string
$sort = 'name'; // string
$currency = 'currency_example'; // string | Also the price in this currency (ISO 4217), by the currency table.
$limit = 25; // int
$offset = 0; // int
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->commerceProducts($parent_node_id, $q, $sort, $currency, $limit, $offset, $if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceProducts: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **parent_node_id** | **int**|  | [optional] [default to 1] |
| **q** | **string**|  | [optional] |
| **sort** | **string**|  | [optional] [default to &#39;name&#39;] |
| **currency** | **string**| Also the price in this currency (ISO 4217), by the currency table. | [optional] |
| **limit** | **int**|  | [optional] [default to 25] |
| **offset** | **int**|  | [optional] [default to 0] |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommerceProducts**](../Model/CommerceProducts.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceWishlistAdd()`

```php
commerceWishlistAdd($commerce_wishlist_add_request): \Exponential\Client\Model\CommerceWishlist
```

Puts a product on the wish list (once).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$commerce_wishlist_add_request = new \Exponential\Client\Model\CommerceWishlistAddRequest(); // \Exponential\Client\Model\CommerceWishlistAddRequest

try {
    $result = $apiInstance->commerceWishlistAdd($commerce_wishlist_add_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceWishlistAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **commerce_wishlist_add_request** | [**\Exponential\Client\Model\CommerceWishlistAddRequest**](../Model/CommerceWishlistAddRequest.md)|  | |

### Return type

[**\Exponential\Client\Model\CommerceWishlist**](../Model/CommerceWishlist.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceWishlistGet()`

```php
commerceWishlistGet($if_none_match): \Exponential\Client\Model\CommerceWishlist
```

The requester's wish list with the products' prices now.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$if_none_match = 'if_none_match_example'; // string | The ETag of an answer the client has: 304 when it is still current.

try {
    $result = $apiInstance->commerceWishlistGet($if_none_match);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceWishlistGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **if_none_match** | **string**| The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**\Exponential\Client\Model\CommerceWishlist**](../Model/CommerceWishlist.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `commerceWishlistRemove()`

```php
commerceWishlistRemove($item_id): \Exponential\Client\Model\CommerceWishlist
```

Takes an item off the wish list.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: bearer
$config = Exponential\Client\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new Exponential\Client\Api\CommerceApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$item_id = 56; // int

try {
    $result = $apiInstance->commerceWishlistRemove($item_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CommerceApi->commerceWishlistRemove: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **item_id** | **int**|  | |

### Return type

[**\Exponential\Client\Model\CommerceWishlist**](../Model/CommerceWishlist.md)

### Authorization

[bearer](../../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`, `application/problem+json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
