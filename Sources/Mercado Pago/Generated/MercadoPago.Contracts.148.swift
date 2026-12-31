public import Coder
public import IETF_RFC_9562
public import JSON
public import JSON_Decimal
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Payment {
    public struct Refunds: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: Int64
    }
}

extension MercadoPago.Path.V1.Payment {
    public var refunds: MercadoPago.Path.V1.Payment.Refunds { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.V1.Payment.Refunds {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPago.Refund] { try await self.contract.v1.payments.refunds.list(id: self.id) }

    public func create(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, amount: JSON.Decimal? = nil) async throws(MercadoPago.Failure) -> MercadoPago.Refund {
        try await self.contract.v1.payments.refunds.create(
            id: self.id,
            MercadoPagoContracts.API.V1.Payments.Refunds.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.Payments.Refunds.Request.Create(amount: amount)
        )
    }
}
