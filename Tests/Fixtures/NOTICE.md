# Notice

## The description

- File: `openapi.yaml`, which is `spec3.yaml` of https://github.com/mercadopago/openapi, unchanged
- Commit: 4bf7b8751434d29f5a1d9a2dfe498c69ce50d3cb of 2 September 2026, the newest on 28 December 2026
- SHA-256: 893ec14bfd912dd377626fa0b4a4e9896afc2fbfb8f67fd6293502d39d0f6d46
- Licence: Apache 2.0, stated in the file (`info.license`) and in the repository; its text stands beside the file, unchanged, as `LICENSE`. That repository has no NOTICE file.

It counts 143 operations on 109 paths, 99 schemas and 7 operations marked as deprecated.

The licences of this repository, AGPL 3.0 only and the commercial licence, cover only what this repository adds, not this file. This package is independent of Mercado Pago and not affiliated with it.

## Where facts beyond the description come from

Read on 28 December 2026. No code was taken from them.

- GUIDES: https://github.com/mercadopago/mercadopago-claude-marketplace at 9255c20421a844f6893bc767b519edf4d2e05b8f, Apache 2.0, Copyright (c) 2026 Mercado Pago (MercadoLibre S.R.L.), in `plugins/mercadopago/skills`
- README: `README.md` of the description's own repository
- NODE: https://github.com/mercadopago/sdk-nodejs at 5215c03d77573ca6ae746ced6a3faab48ad299a3, MIT
- GO: https://github.com/mercadopago/sdk-go at a6faa108d825a51cbf18c7bfef6350cbc32d92fb, MIT

| Fact | Source |
|---|---|
| The access token goes in the header `Authorization` only; the public key in `X-Public-Key` | the description's `securitySchemes`, README |
| The addresses of the OAuth sign-in; `platform_id=mp`; the token request as a form; a refresh may give a new refresh token | the description, GUIDES `mp-integrate/references/guides/marketplace.md` |
| A payout's signature (Ed25519 over the body as sent, in base64) and its headers; test mode; the idempotency key of a payout | GUIDES `mp-integrate/references/guides/payouts.md` |
| What a notification's signature is made over; notifications are tried again for up to 24 hours | GUIDES `mp-webhooks/SKILL.md` and `mp-integrate/references/guides/webhooks.md` |
| A signature's time is in seconds up to ten digits and else in milliseconds; an id with letters is signed in lowercase; notifications of QR codes are not signed | GO `pkg/webhook/webhook.go` |

## What the package changes

The file is unchanged. `profile.json` changes what is read from it:

| Change | Source |
|---|---|
| `PUT /checkout/preferences/{id}/expire` has a name, the tag of its neighbours, and an id that is text | the other calls on a preference, whose ids are text |
| The calls tagged `Point Deprecated` are marked as deprecated | their tag |
| Every amount and rate stated as a binary number, and the amounts of an order stated as text, is a decimal | README, "Amounts" |
| `X-Idempotency-Key` is required on a payment, a refund, a payout and a transaction intent | GUIDES `mp-integrate/references/terminology-rules.md`, `payouts.md` |
| `DELETE /v1/customers/{id}/delete` is `DELETE /v1/customers/{id}` | NODE `customer/remove`, GO `pkg/customer` |
| `GET /authorized_payments` is `GET /authorized_payments/search` | NODE `invoice/search` |
| The refunds of a payment are a list | NODE `paymentRefund/list` |
| A search of merchant orders gives a page (`elements`, `next_offset`, `total`), and an update gives the order; a search of preferences also has `next_offset` and `total` | NODE `merchantOrder/search`, `merchantOrder/update`, `preference/search` |
| A search of subscription plans gives plans, not subscriptions | NODE `preApprovalPlan/search` |
| A payment intent of a terminal can be read, and has `state` | NODE `point/searchPaymentIntent` |
| The replies of these calls are JSON of any shape, where the file states none: creating a payout and a transaction intent; reading a payout's transactions, a transaction intent, a user's points of sale and a QR order | GUIDES `payouts.md` for the first two, which give ids; the others are reads |
| An order need not hold `transactions`, which a manual order must leave out; the payer of a payment has a first and last name, a phone and an address | the file's own text and examples; NODE `payment/commonTypes` |
| Refunds, merchant orders and advanced payments have one type each, where the file writes the same object at each call | the objects are the same |
| Tokens, card numbers, security codes and client secrets do not show in a printed value | |
| Path parameters called `id` are named after what they identify, for orders, customers and cards | |
