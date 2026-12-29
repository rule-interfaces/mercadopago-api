public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evidences: Evidences.Interface, Sendable {
        public protocol Interface {
            func create(claimId: Int64, _ request: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request.Create) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "post-purchase/v1/claims"
        \.claimId
        "actions/evidences"
        HTTP.Body.json(MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences {
    public enum Request {}
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request.Create.TypeValue?
        public var value: String?

        public init(type: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request.Create.TypeValue? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tracking_code": .trackingCode
            case "proof_of_delivery": .proofOfDelivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trackingCode: "tracking_code"
        case .proofOfDelivery: "proof_of_delivery"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trackingCode
        case proofOfDelivery
        case other(String)
    }
}
