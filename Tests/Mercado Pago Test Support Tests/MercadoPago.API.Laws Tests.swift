import Mercado_Pago
import Mercado_Pago_Test_Support
import Testing

@Suite struct `MercadoPago.API.Laws Tests` {}

extension `MercadoPago.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: MercadoPago.API.Call = .v1(.orders(.get(.init(orderId: "01JG28GRB9NYTG6VVS3R5N58YT"))))
        let api = MercadoPago.API(sending: { request in
            guard request.target.reference == "/v1/orders/01JG28GRB9NYTG6VVS3R5N58YT" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"total_amount":"100.00"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try MercadoPago.API.router.request(for: call).target.reference == "/v1/orders/01JG28GRB9NYTG6VVS3R5N58YT")
        #expect(try MercadoPago.API.Laws.reads(call))
        #expect(try await MercadoPago.Path(api).v1.order("01JG28GRB9NYTG6VVS3R5N58YT").get().totalAmount?.text == "100.00")
    }
}
