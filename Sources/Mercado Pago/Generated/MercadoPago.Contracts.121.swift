public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct CardTokens: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var cardTokens: MercadoPago.Path.V1.CardTokens { .init(contract: contract) }
}

extension MercadoPago.Path.V1.CardTokens {
    public func create(
        cardNumber: String,
        expirationMonth: Int64,
        expirationYear: Int64,
        securityCode: String,
        cardholder: MercadoPagoContracts.API.V1.CardTokens.Request.Create.Cardholder
    ) async throws(MercadoPago.Failure) -> MercadoPago.CardToken {
        try await self.contract.v1.cardTokens.create(
            MercadoPagoContracts.API.V1.CardTokens.Request.Create(
                cardNumber: cardNumber,
                expirationMonth: expirationMonth,
                expirationYear: expirationYear,
                securityCode: securityCode,
                cardholder: cardholder
            )
        )
    }
}
