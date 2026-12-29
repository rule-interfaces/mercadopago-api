public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.User {
    public struct Stores: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
    }
}

extension MercadoPago.Path.User {
    public var stores: MercadoPago.Path.User.Stores { .init(contract: contract, userId: userId) }
}

extension MercadoPago.Path.User.Stores {
    public func create(name: String, businessHours: JSON? = nil, location: JSON? = nil, externalId: String? = nil) async throws(MercadoPago.Failure) {
        try await self.contract.users.stores.create(
            userId: self.userId,
            MercadoPagoContracts.API.Users.Stores.Request.Create(name: name, businessHours: businessHours, location: location, externalId: externalId)
        )
    }
}
