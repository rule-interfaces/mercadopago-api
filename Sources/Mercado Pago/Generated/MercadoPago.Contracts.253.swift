public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct AuthorizedPayment: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: Int64
    }
}

extension MercadoPago.Path {
    public func authorizedPayment(_ id: Int64) -> MercadoPago.Path.AuthorizedPayment { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.AuthorizedPayment {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.AuthorizedPayment { try await self.contract.authorizedPayments.get(id: self.id) }
}
