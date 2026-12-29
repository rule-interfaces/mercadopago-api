public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Store: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path {
    public func store(_ id: String) -> MercadoPago.Path.Store { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.Store {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Store { try await self.contract.stores.get(id: self.id) }
}
