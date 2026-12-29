public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi {
    public struct PaymentIntent: Sendable {
        package let contract: MercadoPagoContracts.API
        package let paymentintentid: String
    }
}

extension MercadoPago.Path.Point.IntegrationApi {
    public func paymentIntent(_ paymentintentid: String) -> MercadoPago.Path.Point.IntegrationApi.PaymentIntent { .init(contract: contract, paymentintentid: paymentintentid) }
}

extension MercadoPago.Path.Point.IntegrationApi.PaymentIntent {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.PointPaymentIntent { try await self.contract.point.integrationApi.paymentIntents.get(paymentintentid: self.paymentintentid) }
}
