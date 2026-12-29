public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Customer {
    public struct Card: Sendable {
        package let contract: MercadoPagoContracts.API
        package let customerId: String
        package let cardId: String
    }
}

extension MercadoPago.Path.V1.Customer {
    public func card(_ cardId: String) -> MercadoPago.Path.V1.Customer.Card { .init(contract: contract, customerId: customerId, cardId: cardId) }
}

extension MercadoPago.Path.V1.Customer.Card {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Card { try await self.contract.v1.customers.cards.get(customerId: self.customerId, cardId: self.cardId) }

    public func update(
        expirationMonth: Int64? = nil,
        expirationYear: Int64? = nil,
        cardholder: MercadoPagoContracts.API.V1.Customers.Cards.Request.Update.Cardholder? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Card {
        try await self.contract.v1.customers.cards.update(
            customerId: self.customerId,
            cardId: self.cardId,
            MercadoPagoContracts.API.V1.Customers.Cards.Request.Update(expirationMonth: expirationMonth, expirationYear: expirationYear, cardholder: cardholder)
        )
    }

    public func delete() async throws(MercadoPago.Failure) -> MercadoPago.Card { try await self.contract.v1.customers.cards.delete(customerId: self.customerId, cardId: self.cardId) }
}
