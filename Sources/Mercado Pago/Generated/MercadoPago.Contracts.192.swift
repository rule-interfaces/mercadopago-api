public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi.Device {
    public struct PaymentIntent: Sendable {
        package let contract: MercadoPagoContracts.API
        package let deviceid: String
        package let paymentintentid: String
    }
}

extension MercadoPago.Path.Point.IntegrationApi.Device {
    public func paymentIntent(_ paymentintentid: String) -> MercadoPago.Path.Point.IntegrationApi.Device.PaymentIntent {
        .init(contract: contract, deviceid: deviceid, paymentintentid: paymentintentid)
    }
}

extension MercadoPago.Path.Point.IntegrationApi.Device.PaymentIntent {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(MercadoPago.Failure) {
        try await self.contract.point.integrationApi.devices.paymentIntents.delete(deviceid: self.deviceid, paymentintentid: self.paymentintentid)
    }
}
