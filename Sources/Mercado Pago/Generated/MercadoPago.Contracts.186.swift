public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi {
    public struct Devices: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Point.IntegrationApi {
    public var devices: MercadoPago.Path.Point.IntegrationApi.Devices { .init(contract: contract) }
}

extension MercadoPago.Path.Point.IntegrationApi.Devices {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List { try await self.contract.point.integrationApi.devices.list() }
}
