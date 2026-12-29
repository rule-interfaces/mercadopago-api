public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Payment {
    public struct Refund: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: Int64
        package let refundId: Int64
    }
}

extension MercadoPago.Path.V1.Payment {
    public func refund(_ refundId: Int64) -> MercadoPago.Path.V1.Payment.Refund { .init(contract: contract, id: id, refundId: refundId) }
}

extension MercadoPago.Path.V1.Payment.Refund {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Refund { try await self.contract.v1.payments.refunds.get(id: self.id, refundId: self.refundId) }
}
