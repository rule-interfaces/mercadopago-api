import Byte
import Coder
import Decimal
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import IETF_RFC_9562
import JSON
import JSON_Decimal
import Mercado_Pago
import Mercado_Pago_Test_Support
import Testing

@Suite struct `MercadoPago.API Tests` {}

extension `MercadoPago.API Tests` {
    static let key = "0d5020ed-1af6-469c-ae06-c3bec19954bb"

    static func bytes(_ text: Swift.String) -> [Byte] { text.utf8.map(Byte.init(bitPattern:)) }

    static func text(_ content: [Byte]?) -> Swift.String { Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self) }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> MercadoPago.Path {
        MercadoPago.Path(MercadoPago.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: Self.bytes(body)) }))
    }

    static func card(_ amount: Swift.String) throws -> MercadoPagoContracts.API.V1.Payments.Request.Create {
        let example =
            #"{"transaction_amount":\#(amount),"token":"YOUR_ACCESS_TOKEN","description":"Premium subscription — 1 month","installments":1,"payment_method_id":"visa","payer":{"email":"test@example.com","identification":{"type":"CPF","number":"12345678909"}}}"#
        return try MercadoPagoContracts.API.V1.Payments.Request.Create.coder.parse(example)
    }

    @Test
    func `an order is a whole request, with its amounts and its key as they were given`() async throws {
        let api = MercadoPago.Path(
            MercadoPago.API(sending: { request in
                guard request.method == .post, request.target.reference == "/v1/orders",
                    request.headers[.init(unchecked: "X-Idempotency-Key")].map(\.text) == [Self.key],
                    request.headers[.contentType].map(\.text) == ["application/json"],
                    Self.text(request.content)
                        == #"{"type":"online","total_amount":"100.00","payer":{"email":"customer@example.com"},"transactions":{"payments":[{"amount":"100.00","payment_method":{"id":"pix","type":"bank_transfer"},"expiration_time":"P1D"}]}}"#
                else { return HTTP.Router.Response(status: .badRequest) }
                return HTTP.Router.Response(
                    status: .created,
                    headers: [],
                    content: Self.bytes(#"{"id":"01JG28GRB9NYTG6VVS3R5N58YT","status":"processed","total_amount":"100.00"}"#)
                )
            })
        )
        let order = try await api.v1.orders.create(
            .init(xIdempotencyKey: .init(text: Self.key)),
            .init(
                totalAmount: .init(text: "100.00"),
                payer: .init(email: .init(text: "customer@example.com")),
                transactions: .init(payments: [
                    .init(amount: .init(text: "100.00"), paymentMethod: .init(id: "pix", type: .bankTransfer), expirationTime: "P1D")
                ])
            )
        )

        #expect(order.status == .processed)
        #expect(order.totalAmount?.text == "100.00")
        #expect(order.totalAmount?.value == Decimal.Format128(100))
    }

    @Test(arguments: ["100.50", "10000", "0.10", "0.00", "5000.0", "1234567890123456.78"])
    func `an amount in a number is written as it was given`(amount: Swift.String) throws {
        let request = try Self.card(amount)
        let sent = try MercadoPago.API.router.request(for: .v1(.payments(.create(.init(xIdempotencyKey: .init(text: Self.key)), request))))

        #expect(request.transactionAmount.text == amount)
        #expect(Self.text(sent.content).contains(#""transaction_amount":\#(amount),"#))
    }

    @Test(arguments: ["1000.0", "10000"])
    func `an amount in an address is written as it was given`(amount: Swift.String) throws {
        let query = MercadoPagoContracts.API.V1.PaymentMethods.Installments.Request.ListQuery(paymentMethodId: "visa", amount: .init(text: amount))
        let sent = try MercadoPago.API.router.request(for: .v1(.paymentMethods(.installments(.list(query)))))

        #expect(sent.target.reference == "/v1/payment_methods/installments?payment_method_id=visa&amount=\(amount)")
    }

    @Test
    func `a payment is read with its nulls, its amounts and a status the description does not state`() async throws {
        let body =
            #"{"id":1234567890,"date_created":"2024-01-15T10:30:00.000-03:00","date_approved":null,"issuer_id":null,"status":"novel","currency_id":"CLP","transaction_amount":10000,"transaction_details":{"net_received_amount":9511.05}}"#
        let payment = try await Self.answering(.ok, body).v1.payment(1_234_567_890).get()

        #expect(payment.dateApproved == nil)
        #expect(payment.status == .other("novel"))
        #expect(payment.currencyId == .clp)
        #expect(payment.transactionAmount?.text == "10000")
        #expect(payment.transactionDetails?.netReceivedAmount?.text == "9511.05")
    }

    @Test
    func `the refunds of a payment are a list`() async throws {
        let refunds = try await Self.answering(.ok, #"[{"id":987654321,"amount":50.00,"status":"approved"}]"#).v1.payment(1).refunds.list()

        #expect(refunds.map(\.amount?.text) == ["50.00"])
        #expect(refunds.first?.status == .approved)
    }

    @Test
    func `a payout gives the reply the description leaves out`() async throws {
        let reply = try await Self.answering(.created, #"{"id":"PO-1"}"#).v1.payouts.create(.init(xIdempotencyKey: .init(text: Self.key)), .init())

        #expect(reply["id"] == .string("PO-1"))
    }

    @Test
    func `calls that the client libraries send elsewhere than the description says go there`() throws {
        #expect(try MercadoPago.API.router.request(for: .v1(.customers(.delete(.init(customerId: "1-a"))))).target.reference == "/v1/customers/1-a")
        #expect(try MercadoPago.API.router.request(for: .authorizedPayments(.search(.list(.init(limit: 5))))).target.reference == "/authorized_payments/search?limit=5")
    }

    @Test
    func `the expiry of a preference takes its id as text`() throws {
        let call: MercadoPago.API.Call = .checkout(.preferences(.expire(.create(.init(id: "123456789-abcd1234")))))
        let sent = try MercadoPago.API.router.request(for: call)

        #expect(sent.method == .put)
        #expect(sent.target.reference == "/checkout/preferences/123456789-abcd1234/expire")
    }

    @Test
    func `the secrets of a token and a card do not show`() async throws {
        let body = #"{"access_token":"APP_USR-1234-mmdd-abcd-xxxxxxxxxxxx","token_type":"bearer","expires_in":15552000,"scope":"offline_access read write","user_id":1}"#
        let reply = try await Self.answering(.ok, body).oauth.token.create(
            clientId: "1234567890",
            clientSecret: "YOUR_CLIENT_SECRET",
            grantType: .authorizationCode,
            code: "TG-abc123def456"
        )

        #expect(reply.accessToken == "APP_USR-1234-mmdd-abcd-xxxxxxxxxxxx")
        #expect(reply.expiresIn == 15_552_000)
        #expect(!"\(reply)".contains("APP_USR"))
        #expect(!"\(try Self.card("1"))".contains("YOUR_ACCESS_TOKEN"))
        #expect(!"\(MercadoPago.AccessToken("secret"))".contains("secret"))
    }
}
