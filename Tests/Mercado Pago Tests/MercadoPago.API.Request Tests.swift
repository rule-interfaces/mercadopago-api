import Byte
import Coder
import HTTP
import JSON
import Mercado_Pago
import Testing

@Suite struct `MercadoPago.API.Request Tests` {}

extension `MercadoPago.API.Request Tests` {
    static func sorted(_ json: JSON) -> JSON {
        if let members = json.object {
            return .object(members.map { ($0.key, Self.sorted($0.value)) }.sorted { $0.0 < $1.0 })
        }
        return json.array.map { .array($0.map(Self.sorted)) } ?? json
    }

    static func sorted(_ text: Swift.String) throws -> JSON { Self.sorted(try JSON.parse(text)) }

    static func written<Value: JSON.Coded>(_ type: Value.Type, _ example: Swift.String) throws -> JSON {
        Self.sorted(try Value.coder.json(try Value.coder.parse(example)))
    }

    @Test(arguments: [
        #"{"transaction_amount":100.5,"token":"YOUR_ACCESS_TOKEN","description":"Premium subscription — 1 month","installments":1,"payment_method_id":"visa","payer":{"email":"test@example.com","identification":{"type":"CPF","number":"12345678909"}}}"#,
        #"{"transaction_amount":100.5,"payment_method_id":"pix","payer":{"email":"test@example.com","identification":{"type":"CPF","number":"12345678909"}}}"#,
        #"{"transaction_amount":100.5,"payment_method_id":"bolbradesco","payer":{"email":"test@example.com","first_name":"João","last_name":"Silva","identification":{"type":"CPF","number":"12345678909"}}}"#,
        #"{"transaction_amount":5000.0,"token":"YOUR_ACCESS_TOKEN","description":"Order #1234","installments":3,"payment_method_id":"visa","payer":{"email":"test@example.com","identification":{"type":"DNI","number":"12345678"}}}"#,
        #"{"transaction_amount":500.0,"payment_method_id":"oxxo","date_of_expiration":"2024-12-31T23:59:59.000-06:00","payer":{"email":"test@example.com"}}"#,
    ])
    func `the examples to create a payment are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.V1.Payments.Request.Create.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{}"#,
        #"{"amount":50.0}"#,
    ])
    func `the examples to create a refund are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.V1.Payments.Refunds.Request.Create.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{"type":"online","processing_mode":"automatic","total_amount":"100.00","external_reference":"ORDER-2024-001234","payer":{"email":"customer@example.com"},"transactions":{"payments":[{"amount":"100.00","payment_method":{"id":"visa","type":"credit_card","token":"1c87b6b301010101ddcd92f9bbbb3be2","installments":1}}]}}"#,
        #"{"type":"online","processing_mode":"automatic","total_amount":"100.00","external_reference":"ORDER-2024-001234","payer":{"email":"customer@example.com"},"transactions":{"payments":[{"amount":"100.00","expiration_time":"P1D","payment_method":{"id":"pix","type":"bank_transfer"}}]}}"#,
        #"{"type":"online","processing_mode":"automatic","total_amount":"100.00","external_reference":"ORDER-2024-001234","payer":{"email":"customer@example.com","first_name":"João","last_name":"Silva","identification":{"type":"CPF","number":"99999999999"},"address":{"zip_code":"11034430","street_name":"Av. Paulista","street_number":"100","city":"SAO PAULO","state":"SP"}},"transactions":{"payments":[{"amount":"100.00","expiration_time":"P1D","payment_method":{"id":"bolbradesco","type":"ticket"}}]}}"#,
        #"{"type":"online","processing_mode":"automatic","total_amount":"500.00","external_reference":"ORDER-2024-001234","payer":{"email":"customer@example.com"},"transactions":{"payments":[{"amount":"500.00","expiration_time":"P3D","payment_method":{"id":"oxxo","type":"ticket"}}]}}"#,
        #"{"type":"online","processing_mode":"automatic","total_amount":"1000.00","external_reference":"ORDER-2024-001234","payer":{"email":"customer@example.com"},"transactions":{"payments":[{"amount":"1000.00","expiration_time":"P1D","payment_method":{"id":"clabe","type":"bank_transfer"}}]}}"#,
        #"{"type":"online","processing_mode":"automatic","total_amount":"100000.00","external_reference":"ORDER-2024-001234","payer":{"email":"customer@example.com","entity_type":"individual","first_name":"Juan","last_name":"Pérez","identification":{"type":"NIT","number":"76262349"}},"transactions":{"payments":[{"amount":"100000.00","expiration_time":"PT20M","payment_method":{"id":"pse","type":"bank_transfer","financial_institution":"1051"}}]},"config":{"online":{"callback_url":"https://merchant.com/pse/return"}},"additional_info":{"payer":{"ip_address":"200.100.50.25"}}}"#,
        #"{"type":"online","processing_mode":"automatic","capture_mode":"automatic_async","total_amount":"5000.00","external_reference":"ORDER-2024-001234","payer":{"email":"customer@example.com","identification":{"type":"DNI","number":"12345678"}},"transactions":{"payments":[{"amount":"5000.00","payment_method":{"id":"rapipago","type":"ticket"}}]}}"#,
        #"{"type":"online","processing_mode":"manual","capture_mode":"manual","total_amount":"100.00","external_reference":"ORDER-2024-001234","payer":{"email":"customer@example.com"}}"#,
    ])
    func `the examples to create an order are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.V1.Orders.Request.Create.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{}"#,
        #"{"transactions":[{"id":"transaction_id_here","amount":"50.00"}]}"#,
    ])
    func `the examples to refund an order are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.V1.Orders.Request.Refund.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{"items":[{"title":"Premium Plan","quantity":1,"unit_price":99.9}],"payer":{"email":"customer@example.com"},"back_urls":{"success":"https://mystore.com/success","failure":"https://mystore.com/failure","pending":"https://mystore.com/pending"},"auto_return":"approved"}"#
    ])
    func `the examples to create a preference are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.Checkout.Preferences.Request.Create.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{"reason":"Monthly Premium Subscription","auto_recurring":{"frequency":1,"frequency_type":"months","transaction_amount":29.9,"currency_id":"BRL"}}"#
    ])
    func `the examples to create a subscription plan are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.PreapprovalPlan.Request.Create.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{"client_id":"1234567890","client_secret":"YOUR_CLIENT_SECRET","grant_type":"authorization_code","code":"TG-abc123def456","redirect_uri":"https://myapp.com/oauth/callback"}"#,
        #"{"client_id":"1234567890","client_secret":"YOUR_CLIENT_SECRET","grant_type":"refresh_token","refresh_token":"TG-refresh-token-here"}"#,
    ])
    func `the examples to create OAuth token are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.Oauth.Token.Request.Create.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{"external_reference":"PAYOUT-001","point_of_interaction":{"type":"PIX"},"transaction":{"amount":100.0,"currency_id":"BRL"}}"#
    ])
    func `the examples to create a disbursement (Pix or bank transfer) are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{"name":"Main POS","fixed_amount":false,"store_id":"1234567","external_store_id":"SUC001","external_id":"POS001"}"#
    ])
    func `the examples to create a point of sale are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.Pos.Request.Create.self, example) == Self.sorted(example))
    }

    @Test(arguments: [
        #"{"zip_code":"01310-100","street_name":"Av. Paulista","street_number":"1000","city":"São Paulo","state":"SP"}"#
    ])
    func `the examples to create a customer address are read and written back`(example: Swift.String) throws {
        #expect(try Self.written(MercadoPagoContracts.API.V1.Customers.Addresses.Request.Create.self, example) == Self.sorted(example))
    }
}
