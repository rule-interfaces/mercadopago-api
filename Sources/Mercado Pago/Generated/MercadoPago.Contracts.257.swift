public import Mercado_Pago_Types

extension MercadoPago.Path.User.Stores {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
    }
}

extension MercadoPago.Path.User.Stores {
    public var search: MercadoPago.Path.User.Stores.Search { .init(contract: contract, userId: userId) }
}

extension MercadoPago.Path.User.Stores.Search {
    public func list(externalId: String? = nil) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Users.Stores.Search.Reply.List {
        try await self.contract.users.stores.search.list(userId: self.userId, MercadoPagoContracts.API.Users.Stores.Search.Request.ListQuery(externalId: externalId))
    }
}
