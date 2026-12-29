public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PostPurchase.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Claims: Claims.Interface, Sendable {
        public protocol Interface {
            var search: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search { get }
            var reasons: MercadoPagoContracts.API.PostPurchase.V1.Claims.Reasons { get }
            var statusHistory: MercadoPagoContracts.API.PostPurchase.V1.Claims.StatusHistory { get }
            var evidences: MercadoPagoContracts.API.PostPurchase.V1.Claims.Evidences { get }
            var messages: MercadoPagoContracts.API.PostPurchase.V1.Claims.Messages { get }
            var actions: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions { get }
            var attachments: MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments { get }
            var expectedResolutions: MercadoPagoContracts.API.PostPurchase.V1.Claims.ExpectedResolutions { get }
            func get(claimId: Int64) async throws(MercadoPago.Failure) -> MercadoPago.Claim
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("post-purchase/v1/claims/search")
        "post-purchase/v1/claims"
        \.claimId
    }
}
