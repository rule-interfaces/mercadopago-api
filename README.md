# mercadopago-api

An unofficial interface for the Mercado Pago API. Not affiliated with or endorsed by Mercado Pago.

The API of Mercado Pago in Swift: orders, payments, subscriptions, shops, terminals, payouts and reports

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/mercadopago-api", branch: "main")`
- `.product(name: "Mercado Pago", package: "mercadopago-api")`
- `.product(name: "Mercado Pago HTTP Client", package: "mercadopago-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Mercado Pago Test Support", package: "mercadopago-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Mercado Pago` (library)
- `Mercado Pago HTTP Client` (library)
- `Mercado Pago Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `MercadoPagoContracts.API.AuthorizedPayments`

- `get(id:)`: `GET /authorized_payments/{id}`

### `MercadoPagoContracts.API.AuthorizedPayments.Search`

- `list(_:)`: `GET /authorized_payments/search`

### `MercadoPagoContracts.API.Checkout.Preferences`

- `create(_:)`: `POST /checkout/preferences`
- `get(id:)`: `GET /checkout/preferences/{id}`
- `update(id:_:)`: `PUT /checkout/preferences/{id}`

### `MercadoPagoContracts.API.Checkout.Preferences.Expire`

- `create(id:)`: `PUT /checkout/preferences/{id}/expire`

### `MercadoPagoContracts.API.Checkout.Preferences.Search`

- `list(_:)`: `GET /checkout/preferences/search`

### `MercadoPagoContracts.API.Instore.Integrator`

- `get()`: `GET /instore/integrator`
- `update(_:)`: `PATCH /instore/integrator`

### `MercadoPagoContracts.API.Instore.Orders`

- `confirmation(merchantOrderId:_:)`: `POST /instore/orders/{merchantOrderId}/confirmation`

### `MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos.Qrs`

- `create(userId:externalPosId:_:)`: `POST /instore/orders/qr/seller/collectors/{userId}/pos/{externalPosId}/qrs`
- `createDynamic(userId:externalPosId:_:)`: `PUT /instore/orders/qr/seller/collectors/{userId}/pos/{externalPosId}/qrs`

### `MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders`

- `get(userId:externalPosId:)`: `GET /instore/qr/seller/collectors/{userId}/pos/{externalPosId}/orders`
- `delete(userId:externalPosId:)`: `DELETE /instore/qr/seller/collectors/{userId}/pos/{externalPosId}/orders`

### `MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores.Pos.Orders`

- `create(userId:externalStoreId:externalPosId:_:)`: `PUT /instore/qr/seller/collectors/{userId}/stores/{externalStoreId}/pos/{externalPosId}/orders`

### `MercadoPagoContracts.API.MerchantOrders`

- `create(_:)`: `POST /merchant_orders`
- `get(id:)`: `GET /merchant_orders/{id}`
- `update(id:_:)`: `PUT /merchant_orders/{id}`

### `MercadoPagoContracts.API.MerchantOrders.Search`

- `list(_:)`: `GET /merchant_orders/search`

### `MercadoPagoContracts.API.Mpmobile.Instore.Qr`

- `create(userId:externalId:_:)`: `PUT /mpmobile/instore/qr/{userId}/{externalId}`
- `delete(userId:externalId:)`: `DELETE /mpmobile/instore/qr/{userId}/{externalId}`

### `MercadoPagoContracts.API.Oauth.Token`

- `create(_:)`: `POST /oauth/token`

### `MercadoPagoContracts.API.Point.IntegrationApi.Devices`

- `list()`: `GET /point/integration-api/devices`

### `MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents`

- `create(deviceid:_:)`: `POST /point/integration-api/devices/{deviceid}/payment-intents`
- `delete(deviceid:paymentintentid:)`: `DELETE /point/integration-api/devices/{deviceid}/payment-intents/{paymentintentid}`

### `MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund`

- `create(deviceid:_:)`: `POST /point/integration-api/devices/{deviceid}/refund`
- `delete(deviceid:refundintentid:)`: `DELETE /point/integration-api/devices/{deviceid}/refund/{refundintentid}`

### `MercadoPagoContracts.API.Point.IntegrationApi.PaymentIntents`

- `get(paymentintentid:)`: `GET /point/integration-api/payment-intents/{paymentintentid}`

### `MercadoPagoContracts.API.Point.IntegrationApi.Refund`

- `get(refundintentid:)`: `GET /point/integration-api/refund/{refundintentid}`

### `MercadoPagoContracts.API.Pos`

- `list(_:)`: `GET /pos`
- `create(_:)`: `POST /pos`
- `get(id:)`: `GET /pos/{id}`
- `update(id:_:)`: `PUT /pos/{id}`
- `delete(id:)`: `DELETE /pos/{id}`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims`

- `get(claimId:)`: `GET /post-purchase/v1/claims/{claimId}`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences`

- `create(claimId:_:)`: `POST /post-purchase/v1/claims/{claimId}/actions/evidences`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.OpenDispute`

- `create(claimId:)`: `POST /post-purchase/v1/claims/{claimId}/actions/open-dispute`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage`

- `create(claimId:_:_:)`: `POST /post-purchase/v1/claims/{claimId}/actions/send-message`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments`

- `create(claimId:_:)`: `POST /post-purchase/v1/claims/{claimId}/attachments`
- `get(claimId:fileName:)`: `GET /post-purchase/v1/claims/{claimId}/attachments/{fileName}`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Download`

- `get(claimId:fileName:)`: `GET /post-purchase/v1/claims/{claimId}/attachments/{fileName}/download`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Evidences`

- `list(claimId:)`: `GET /post-purchase/v1/claims/{claimId}/evidences`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.ExpectedResolutions`

- `list(claimId:)`: `GET /post-purchase/v1/claims/{claimId}/expected-resolutions`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Messages`

- `list(claimId:)`: `GET /post-purchase/v1/claims/{claimId}/messages`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Reasons`

- `get(reasonId:)`: `GET /post-purchase/v1/claims/reasons/{reasonId}`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.Search`

- `list(_:)`: `GET /post-purchase/v1/claims/search`

### `MercadoPagoContracts.API.PostPurchase.V1.Claims.StatusHistory`

- `list(claimId:)`: `GET /post-purchase/v1/claims/{claimId}/status_history`

### `MercadoPagoContracts.API.Preapproval`

- `create(_:)`: `POST /preapproval`
- `get(id:)`: `GET /preapproval/{id}`
- `update(id:_:)`: `PUT /preapproval/{id}`

### `MercadoPagoContracts.API.Preapproval.Export`

- `get(_:)`: `GET /preapproval/export`

### `MercadoPagoContracts.API.Preapproval.Search`

- `list(_:)`: `GET /preapproval/search`

### `MercadoPagoContracts.API.PreapprovalPlan`

- `create(_:)`: `POST /preapproval_plan`
- `get(id:)`: `GET /preapproval_plan/{id}`
- `update(id:_:)`: `PUT /preapproval_plan/{id}`

### `MercadoPagoContracts.API.PreapprovalPlan.Search`

- `list(_:)`: `GET /preapproval_plan/search`

### `MercadoPagoContracts.API.Stores`

- `get(id:)`: `GET /stores/{id}`

### `MercadoPagoContracts.API.Terminals.V1.Actions`

- `create(_:)`: `POST /terminals/v1/actions`
- `get(actionId:)`: `GET /terminals/v1/actions/{actionId}`
- `cancel(actionId:)`: `POST /terminals/v1/actions/{actionId}/cancel`

### `MercadoPagoContracts.API.Terminals.V1.List`

- `get()`: `GET /terminals/v1/list`

### `MercadoPagoContracts.API.Terminals.V1.Setup`

- `update(_:)`: `PATCH /terminals/v1/setup`

### `MercadoPagoContracts.API.Users.Pos`

- `list(userId:)`: `GET /users/{userId}/pos`

### `MercadoPagoContracts.API.Users.Stores`

- `create(userId:_:)`: `POST /users/{userId}/stores`
- `update(userId:id:_:)`: `PUT /users/{userId}/stores/{id}`
- `delete(userId:id:)`: `DELETE /users/{userId}/stores/{id}`

### `MercadoPagoContracts.API.Users.Stores.Search`

- `list(userId:_:)`: `GET /users/{userId}/stores/search`

### `MercadoPagoContracts.API.V1.Account.ReleaseReport`

- `listReleaseReport()`: `GET /v1/account/release_report`
- `create(_:)`: `POST /v1/account/release_report`
- `get(fileName:)`: `GET /v1/account/release_report/{fileName}`

### `MercadoPagoContracts.API.V1.Account.ReleaseReport.Config`

- `get()`: `GET /v1/account/release_report/config`
- `create(_:)`: `POST /v1/account/release_report/config`
- `update(_:)`: `PUT /v1/account/release_report/config`

### `MercadoPagoContracts.API.V1.Account.ReleaseReport.List`

- `get()`: `GET /v1/account/release_report/list`

### `MercadoPagoContracts.API.V1.Account.ReleaseReport.Schedule`

- `create()`: `POST /v1/account/release_report/schedule`
- `delete()`: `DELETE /v1/account/release_report/schedule`

### `MercadoPagoContracts.API.V1.Account.ReleaseReport.Search`

- `list(_:)`: `GET /v1/account/release_report/search`

### `MercadoPagoContracts.API.V1.Account.ReleaseReport.Task`

- `get(taskId:)`: `GET /v1/account/release_report/task/{taskId}`

### `MercadoPagoContracts.API.V1.Account.SettlementReport`

- `listSettlementReport()`: `GET /v1/account/settlement_report`
- `create(_:)`: `POST /v1/account/settlement_report`
- `get(fileName:)`: `GET /v1/account/settlement_report/{fileName}`

### `MercadoPagoContracts.API.V1.Account.SettlementReport.Config`

- `get()`: `GET /v1/account/settlement_report/config`
- `create(_:)`: `POST /v1/account/settlement_report/config`
- `update(_:)`: `PUT /v1/account/settlement_report/config`

### `MercadoPagoContracts.API.V1.Account.SettlementReport.List`

- `get()`: `GET /v1/account/settlement_report/list`

### `MercadoPagoContracts.API.V1.Account.SettlementReport.Schedule`

- `create()`: `POST /v1/account/settlement_report/schedule`
- `delete()`: `DELETE /v1/account/settlement_report/schedule`

### `MercadoPagoContracts.API.V1.Account.SettlementReport.Search`

- `list(_:)`: `GET /v1/account/settlement_report/search`

### `MercadoPagoContracts.API.V1.Account.SettlementReport.Task`

- `get(taskId:)`: `GET /v1/account/settlement_report/task/{taskId}`

### `MercadoPagoContracts.API.V1.AdvancedPayments`

- `create(_:_:)`: `POST /v1/advanced_payments`
- `get(advancedPaymentId:)`: `GET /v1/advanced_payments/{advancedPaymentId}`
- `update(advancedPaymentId:_:)`: `PUT /v1/advanced_payments/{advancedPaymentId}`

### `MercadoPagoContracts.API.V1.CardTokens`

- `create(_:)`: `POST /v1/card_tokens`
- `get(id:)`: `GET /v1/card_tokens/{id}`

### `MercadoPagoContracts.API.V1.Chargebacks`

- `get(id:)`: `GET /v1/chargebacks/{id}`
- `update(id:_:)`: `PUT /v1/chargebacks/{id}`

### `MercadoPagoContracts.API.V1.Customers`

- `create(_:)`: `POST /v1/customers`
- `get(customerId:)`: `GET /v1/customers/{customerId}`
- `update(customerId:_:)`: `PUT /v1/customers/{customerId}`
- `delete(customerId:)`: `DELETE /v1/customers/{customerId}`

### `MercadoPagoContracts.API.V1.Customers.Addresses`

- `list(customerId:)`: `GET /v1/customers/{customerId}/addresses`
- `create(customerId:_:)`: `POST /v1/customers/{customerId}/addresses`
- `get(customerId:addressId:)`: `GET /v1/customers/{customerId}/addresses/{addressId}`
- `update(customerId:addressId:_:)`: `PUT /v1/customers/{customerId}/addresses/{addressId}`
- `delete(customerId:addressId:)`: `DELETE /v1/customers/{customerId}/addresses/{addressId}`

### `MercadoPagoContracts.API.V1.Customers.Cards`

- `list(customerId:)`: `GET /v1/customers/{customerId}/cards`
- `create(customerId:_:)`: `POST /v1/customers/{customerId}/cards`
- `get(customerId:cardId:)`: `GET /v1/customers/{customerId}/cards/{cardId}`
- `update(customerId:cardId:_:)`: `PUT /v1/customers/{customerId}/cards/{cardId}`
- `delete(customerId:cardId:)`: `DELETE /v1/customers/{customerId}/cards/{cardId}`

### `MercadoPagoContracts.API.V1.Customers.Search`

- `list(_:)`: `GET /v1/customers/search`

### `MercadoPagoContracts.API.V1.IdentificationTypes`

- `list()`: `GET /v1/identification_types`

### `MercadoPagoContracts.API.V1.Orders`

- `list(_:)`: `GET /v1/orders`
- `create(_:_:)`: `POST /v1/orders`
- `cancel(orderId:_:)`: `POST /v1/orders/{orderId}/cancel`
- `process(orderId:_:)`: `POST /v1/orders/{orderId}/process`
- `capture(orderId:_:)`: `POST /v1/orders/{orderId}/capture`
- `refund(orderId:_:_:)`: `POST /v1/orders/{orderId}/refund`
- `get(orderId:)`: `GET /v1/orders/{orderId}`

### `MercadoPagoContracts.API.V1.Orders.Transactions`

- `update(orderId:transactionId:_:_:)`: `PUT /v1/orders/{orderId}/transactions/{transactionId}`
- `delete(orderId:transactionId:)`: `DELETE /v1/orders/{orderId}/transactions/{transactionId}`
- `create(orderId:_:_:)`: `POST /v1/orders/{orderId}/transactions`

### `MercadoPagoContracts.API.V1.PaymentMethods`

- `list()`: `GET /v1/payment_methods`

### `MercadoPagoContracts.API.V1.PaymentMethods.Installments`

- `list(_:)`: `GET /v1/payment_methods/installments`

### `MercadoPagoContracts.API.V1.Payments`

- `create(_:_:)`: `POST /v1/payments`
- `get(id:)`: `GET /v1/payments/{id}`
- `update(id:_:)`: `PUT /v1/payments/{id}`

### `MercadoPagoContracts.API.V1.Payments.Cancellations`

- `create(id:_:)`: `PUT /v1/payments/{id}/cancellations`

### `MercadoPagoContracts.API.V1.Payments.Refunds`

- `list(id:)`: `GET /v1/payments/{id}/refunds`
- `create(id:_:_:)`: `POST /v1/payments/{id}/refunds`
- `get(id:refundId:)`: `GET /v1/payments/{id}/refunds/{refundId}`

### `MercadoPagoContracts.API.V1.Payments.Search`

- `list(_:)`: `GET /v1/payments/search`

### `MercadoPagoContracts.API.V1.Payouts`

- `create(_:_:)`: `POST /v1/payouts`

### `MercadoPagoContracts.API.V1.Payouts.Transactions`

- `list(payoutId:)`: `GET /v1/payouts/{payoutId}/transactions`

### `MercadoPagoContracts.API.V1.Payouts.Transactions.Cancel`

- `create(payoutId:transactionId:)`: `PUT /v1/payouts/{payoutId}/transactions/{transactionId}/cancel`

### `MercadoPagoContracts.API.V1.TransactionIntents`

- `get(id:)`: `GET /v1/transaction-intents/{id}`

### `MercadoPagoContracts.API.V1.TransactionIntents.Process`

- `create(_:_:)`: `POST /v1/transaction-intents/process`

### `MercadoPagoContracts.API.V2.WalletConnect.Agreements`

- `create(_:_:_:)`: `POST /v2/wallet_connect/agreements`
- `get(agreementId:_:_:)`: `GET /v2/wallet_connect/agreements/{agreementId}`
- `delete(agreementId:_:_:)`: `DELETE /v2/wallet_connect/agreements/{agreementId}`
- `payerToken(agreementId:_:_:)`: `POST /v2/wallet_connect/agreements/{agreementId}/payer_token`

### `MercadoPagoContracts.API.V2.WalletConnect.Coupons`

- `create(_:_:)`: `POST /v2/wallet_connect/coupons`

### `MercadoPagoContracts.API.V2.WalletConnect.Discounts`

- `create(_:_:)`: `POST /v2/wallet_connect/discounts`

## Laws

- `MercadoPago.API.Laws.reads(_:)`

## Left out

- The marketplace API of Mercado Libre is not part of this package.
- Mercado Pago calls the Payments API (`/v1/payments`) legacy and advises Orders for new work. The 7 calls the description marks as deprecated and the 4 it tags `Point Deprecated` are deprecated in the chain of calls.
- Wallet Connect needs direct contact with Mercado Pago's team first, says its documentation.
- In which country a call works is not told by the types: the description marks only 3 calls with countries. Mercado Pago's own README has a table by product.
- The description gives the receiver of a payout no fields, so it is `JSON`. Its replies to a payout, a transaction intent, a user's points of sale and a QR order are `JSON` too, because it states none.
- Mercado Pago's client libraries have calls that the description lacks, such as the search of chargebacks and the events of an order. They are not here.
- Notifications of QR codes carry no signature, say Mercado Pago's client libraries, so they cannot be checked.
- Nothing was tried against Mercado Pago: neither the signature of a payout nor the sign-in.

## Notice

Nearly every call of this API that writes moves money, and there is no separate test host: test users run against the production address, `https://api.mercadopago.com`. These calls move money, or lead to it:

- **Orders**: `POST /v1/orders`, its `process`, `capture`, `cancel` and `refund`, and its `transactions`.
- **Payments**: `POST /v1/payments`, `PUT /v1/payments/{id}` (captures or cancels), `POST /v1/payments/{id}/refunds`, `PUT /v1/payments/{id}/cancellations`.
- **Wallet Connect**: `POST /v1/advanced_payments` and `PUT /v1/advanced_payments/{advanced_payment_id}` (captures or cancels).
- **Payouts**: `POST /v1/payouts`, `POST /v1/transaction-intents/process`, and the `cancel` of a payout's transaction.
- **Subscriptions**, which charge again and again: `POST /preapproval`, `PUT /preapproval/{id}`, `PUT /preapproval_plan/{id}`.
- **Terminals**: `POST /point/integration-api/devices/{deviceid}/payment-intents` and the `refund` there.
- **QR codes in a shop**: `POST /instore/orders/{merchant_order_id}/confirmation`, which pays out cash, and the four deprecated calls that put an order on a QR code.
- **What a payer pays from**: `POST` and `PUT /checkout/preferences`, `POST` and `PUT /merchant_orders`.

What to know of them:

- The package never sends such a call a second time by itself. After `unreachable` or `unreadable` the call may have been carried out: send it again with the same `X-Idempotency-Key`, or look it up first. The key is an argument that you give, and orders, payments, refunds, advanced payments and payouts require it.
- Amounts are decimals in the currency itself, not cents (`100.50`), and the Chilean peso has no decimals (`10000`). They are written digit for digit as you give them and never pass through a `Double`. One exception: `amount` of a terminal's payment intent is a whole number of cents (`1500` is 15.00).

How it is used:

- **Card tokens** are made in the payer's own program with the public key alone: `MercadoPago.client(key:over:)`. An access token and a public key are two types.
- **For another seller**: `MercadoPago.server(over:wall:)` is Mercado Pago's OAuth 2.0 server. Give `attempt` the extension `MercadoPago.platform`, and give `MercadoPago.client(credential:over:)` the `OAuth.Credential`, which renews its token and keeps the newest refresh token.
- **Payouts** in production are signed: `MercadoPago.client(token:payouts:over:)` with `.signed(by:)` and your Ed25519 key signs the bytes that are sent. `.test` marks each payout call as a test.
- **Notifications**: `MercadoPago.Webhook.Signature.moment(of:id:request:secret:)` checks `x-signature` in constant time and gives its time, so that you can refuse an old one. Mercado Pago tries again for up to 24 hours. The body is a `MercadoPago.WebhookNotification`.
- **Too many requests** (429) are the failure `limited`, with the seconds to wait where Mercado Pago states them.

The package is made from Mercado Pago's own OpenAPI description, `spec3.yaml` of https://github.com/mercadopago/openapi, which `Tests/Fixtures/openapi.yaml` holds unchanged under its own licence, Apache 2.0. Our licences cover only what we add. `Tests/Fixtures/NOTICE.md` gives its commit, the sources of what the package adds, and each place where the package differs from it. This package is independent of Mercado Pago.

`swift run --traits Generator "Mercado Pago Generator" generate --description Tests/Fixtures/openapi.yaml` writes the generated code again, and `coverage` in the place of `generate` lists what is missing.
