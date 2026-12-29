public import HTTP
public import HTTP_Router_Reply
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Payments: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var payments: MercadoPago.Path.V1.Payments { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Payments {
    public func create(
        _ headers: MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders,
        _ request: MercadoPagoContracts.API.V1.Payments.Request.Create
    ) async throws(MercadoPago.Failure) -> MercadoPago.Payment {
        try await self.contract.v1.payments.create(headers, request).body
    }

    public func createReply(
        _ headers: MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders,
        _ request: MercadoPagoContracts.API.V1.Payments.Request.Create
    ) async throws(MercadoPago.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MercadoPago.Payment> {
        try await self.contract.v1.payments.create(headers, request)
    }
}
