public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PostPurchase.V1.Claims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reasons: Reasons.Interface, Sendable {
        public protocol Interface {
            func get(reasonId: String) async throws(MercadoPago.Failure) -> MercadoPago.ClaimReason
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Reasons: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Reasons.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "post-purchase/v1/claims/reasons"
        \.reasonId
    }
}
