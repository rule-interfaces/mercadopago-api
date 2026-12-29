public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi {
    public struct PaymentIntents: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Point.IntegrationApi {
    public var paymentIntents: MercadoPago.Path.Point.IntegrationApi.PaymentIntents { .init(contract: contract) }
}
