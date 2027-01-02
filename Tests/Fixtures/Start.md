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

`swift run --traits Generator "Mercado Pago Generator" generate --description Tests/Fixtures/openapi.yaml` writes the generated code again, and `coverage` in the place of `generate` lists what is missing.
