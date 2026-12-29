public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Point.IntegrationApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentIntents: PaymentIntents.Interface, Sendable {
        public protocol Interface {
            func get(paymentintentid: String) async throws(MercadoPago.Failure) -> MercadoPago.PointPaymentIntent
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.PaymentIntents: HTTP.Interface {}

extension MercadoPagoContracts.API.Point.IntegrationApi.PaymentIntents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "point/integration-api/payment-intents"
        \.paymentintentid
    }
}
