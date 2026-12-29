public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PostPurchase.V1.Claims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExpectedResolutions: ExpectedResolutions.Interface, Sendable {
        public protocol Interface {
            func list(claimId: Int64) async throws(MercadoPago.Failure) -> [MercadoPago.MediationResolution]
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.ExpectedResolutions: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.ExpectedResolutions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("post-purchase/v1/claims/reasons/{}")
        "post-purchase/v1/claims"
        \.claimId
        "expected-resolutions"
    }
}
