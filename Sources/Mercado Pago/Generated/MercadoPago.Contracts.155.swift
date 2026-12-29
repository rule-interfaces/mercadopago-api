public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Customer {
    public struct Cards: Sendable {
        package let contract: MercadoPagoContracts.API
        package let customerId: String
    }
}

extension MercadoPago.Path.V1.Customer {
    public var cards: MercadoPago.Path.V1.Customer.Cards { .init(contract: contract, customerId: customerId) }
}

extension MercadoPago.Path.V1.Customer.Cards {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPago.Card] { try await self.contract.v1.customers.cards.list(customerId: self.customerId) }

    public func create(token: String) async throws(MercadoPago.Failure) -> MercadoPago.Card {
        try await self.contract.v1.customers.cards.create(customerId: self.customerId, MercadoPagoContracts.API.V1.Customers.Cards.Request.Create(token: token))
    }
}
