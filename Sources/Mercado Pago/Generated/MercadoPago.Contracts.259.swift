public import Mercado_Pago_Types

extension MercadoPago.Path.User {
    public struct Store: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let id: String
    }
}

extension MercadoPago.Path.User {
    public func store(_ id: String) -> MercadoPago.Path.User.Store { .init(contract: contract, userId: userId, id: id) }
}

extension MercadoPago.Path.User.Store {
    public func update(
        name: String,
        externalId: String? = nil,
        businessHours: MercadoPagoContracts.API.Users.Stores.Request.Update.BusinessHours? = nil,
        location: MercadoPagoContracts.API.Users.Stores.Request.Update.Location? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Store {
        try await self.contract.users.stores.update(
            userId: self.userId,
            id: self.id,
            MercadoPagoContracts.API.Users.Stores.Request.Update(name: name, externalId: externalId, businessHours: businessHours, location: location)
        )
    }

    public func delete() async throws(MercadoPago.Failure) { try await self.contract.users.stores.delete(userId: self.userId, id: self.id) }
}
