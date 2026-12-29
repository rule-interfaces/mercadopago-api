public import JSON
public import JSON_Decimal
public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi.Device {
    public struct Refund: Sendable {
        package let contract: MercadoPagoContracts.API
        package let deviceid: String
    }
}

extension MercadoPago.Path.Point.IntegrationApi.Device {
    public var refund: MercadoPago.Path.Point.IntegrationApi.Device.Refund { .init(contract: contract, deviceid: deviceid) }
}

extension MercadoPago.Path.Point.IntegrationApi.Device.Refund {
    public func create(paymentId: Int64, amount: JSON.Decimal? = nil) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Reply.Create {
        try await self.contract.point.integrationApi.devices.refund.create(
            deviceid: self.deviceid,
            MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Request.Create(paymentId: paymentId, amount: amount)
        )
    }
}
