public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi.Device {
    public struct PaymentIntents: Sendable {
        package let contract: MercadoPagoContracts.API
        package let deviceid: String
    }
}

extension MercadoPago.Path.Point.IntegrationApi.Device {
    public var paymentIntents: MercadoPago.Path.Point.IntegrationApi.Device.PaymentIntents { .init(contract: contract, deviceid: deviceid) }
}

extension MercadoPago.Path.Point.IntegrationApi.Device.PaymentIntents {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        amount: Int64,
        description: String? = nil,
        payment: MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create.Payment? = nil,
        printOnTerminal: Bool? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.PointPaymentIntent {
        try await self.contract.point.integrationApi.devices.paymentIntents.create(
            deviceid: self.deviceid,
            MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create(amount: amount, description: description, payment: payment, printOnTerminal: printOnTerminal)
        )
    }
}
