public import Mercado_Pago_Types

extension MercadoPago.Path.Point {
    public struct IntegrationApi: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Point {
    public var integrationApi: MercadoPago.Path.Point.IntegrationApi { .init(contract: contract) }
}
