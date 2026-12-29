public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenDispute: OpenDispute.Interface, Sendable {
        public protocol Interface {
            func create(claimId: Int64) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.OpenDispute: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.OpenDispute.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "post-purchase/v1/claims"
        \.claimId
        "actions/open-dispute"
    }
}
