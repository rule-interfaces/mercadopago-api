public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendMessage: SendMessage.Interface, Sendable {
        public protocol Interface {
            func create(
                claimId: Int64,
                _ query: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request.CreateQuery,
                _ request: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request.Create
            ) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "post-purchase/v1/claims"
        \.claimId
        "actions/send-message"
        HTTP.Query.form(MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request.CreateQuery.self)
        HTTP.Body.json(MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage {
    public enum Request {}
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var applicationId: String?

        public init(applicationId: String? = nil) {
            self.applicationId = applicationId
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var attachments: [String]?

        public init(message: String, attachments: [String]? = nil) {
            self.message = message
            self.attachments = attachments
        }
    }
}
