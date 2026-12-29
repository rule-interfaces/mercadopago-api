public import Mercado_Pago_Types

extension MercadoPago.Path.Checkout.Preference {
    public struct Expire: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path.Checkout.Preference {
    public var expire: MercadoPago.Path.Checkout.Preference.Expire { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.Checkout.Preference.Expire {
    public func create() async throws(MercadoPago.Failure) -> MercadoPago.Preference { try await self.contract.checkout.preferences.expire.create(id: self.id) }
}
