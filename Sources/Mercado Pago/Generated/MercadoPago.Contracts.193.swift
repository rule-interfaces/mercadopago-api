public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi.Device {
    public struct RefundIntent: Sendable {
        package let contract: MercadoPagoContracts.API
        package let deviceid: String
        package let refundintentid: String
    }
}

extension MercadoPago.Path.Point.IntegrationApi.Device {
    public func refundIntent(_ refundintentid: String) -> MercadoPago.Path.Point.IntegrationApi.Device.RefundIntent { .init(contract: contract, deviceid: deviceid, refundintentid: refundintentid) }
}

extension MercadoPago.Path.Point.IntegrationApi.Device.RefundIntent {
    public func delete() async throws(MercadoPago.Failure) { try await self.contract.point.integrationApi.devices.refund.delete(deviceid: self.deviceid, refundintentid: self.refundintentid) }
}
