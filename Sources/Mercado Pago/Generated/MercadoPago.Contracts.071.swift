public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Instore {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrator: Integrator.Interface, Sendable {
        public protocol Interface {
            func get() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Instore.Integrator.Reply.Get
            func update(_ request: MercadoPagoContracts.API.Instore.Integrator.Request.Update) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Instore.Integrator: HTTP.Interface {}

extension MercadoPagoContracts.API.Instore.Integrator.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "instore/integrator"
    }
}

extension MercadoPagoContracts.API.Instore.Integrator.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "instore/integrator"
        HTTP.Body.json(MercadoPagoContracts.API.Instore.Integrator.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.Instore.Integrator {
    public enum Request {}
}

extension MercadoPagoContracts.API.Instore.Integrator.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.callbackUrl = callbackUrl
            self.notificationUrl = notificationUrl
        }
    }
}

extension MercadoPagoContracts.API.Instore.Integrator {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Instore.Integrator.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.callbackUrl = callbackUrl
        }
    }
}
