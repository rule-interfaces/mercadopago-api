public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi {
    public struct Refund: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Point.IntegrationApi {
    public var refund: MercadoPago.Path.Point.IntegrationApi.Refund { .init(contract: contract) }
}
