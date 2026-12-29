public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi {
    public struct Device: Sendable {
        package let contract: MercadoPagoContracts.API
        package let deviceid: String
    }
}

extension MercadoPago.Path.Point.IntegrationApi {
    public func device(_ deviceid: String) -> MercadoPago.Path.Point.IntegrationApi.Device { .init(contract: contract, deviceid: deviceid) }
}
