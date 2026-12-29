public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct CardToken: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path.V1 {
    public func cardToken(_ id: String) -> MercadoPago.Path.V1.CardToken { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.V1.CardToken {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.CardToken { try await self.contract.v1.cardTokens.get(id: self.id) }
}
