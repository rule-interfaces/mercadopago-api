public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(claimId: Int64, fileName: String) async throws(MercadoPago.Failure) -> [Byte]
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Download: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "post-purchase/v1/claims"
        \.claimId
        "attachments"
        \.fileName
        "download"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, MercadoPago.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: MercadoPago.Failure.refusal)
    }
}
