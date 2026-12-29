public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreapprovalPlan: PreapprovalPlan.Interface, Sendable {
        public protocol Interface {
            var search: MercadoPagoContracts.API.PreapprovalPlan.Search { get }
            func create(_ request: MercadoPagoContracts.API.PreapprovalPlan.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionPlan
            func get(id: String) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionPlan
            func update(id: String, _ request: MercadoPagoContracts.API.PreapprovalPlan.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionPlan
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan: HTTP.Interface {}

extension MercadoPagoContracts.API.PreapprovalPlan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "preapproval_plan"
        HTTP.Body.json(MercadoPagoContracts.API.PreapprovalPlan.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("preapproval_plan/search")
        "preapproval_plan"
        \.id
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "preapproval_plan"
        \.id
        HTTP.Body.json(MercadoPagoContracts.API.PreapprovalPlan.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan {
    public enum Request {}
}

extension MercadoPagoContracts.API.PreapprovalPlan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reason: String
        public var autoRecurring: MercadoPago.AutoRecurring
        public var paymentMethodsAllowed: MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed?
        public var backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            reason: String,
            autoRecurring: MercadoPago.AutoRecurring,
            paymentMethodsAllowed: MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed? = nil,
            backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.reason = reason
            self.autoRecurring = autoRecurring
            self.paymentMethodsAllowed = paymentMethodsAllowed
            self.backUrl = backUrl
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var reason: String
        public var autoRecurring: MercadoPago.AutoRecurring
        public var paymentMethodsAllowed: MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed?
        public var backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            reason: String,
            autoRecurring: MercadoPago.AutoRecurring,
            paymentMethodsAllowed: MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed? = nil,
            backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.reason = reason
            self.autoRecurring = autoRecurring
            self.paymentMethodsAllowed = paymentMethodsAllowed
            self.backUrl = backUrl
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentTypes: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethods: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodsAllowed: Hashable, Sendable, JSON.Coded {
        public var paymentTypes: [MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed.PaymentTypes]?
        public var paymentMethods: [MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed.PaymentMethods]?

        public init(
            paymentTypes: [MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed.PaymentTypes]? = nil,
            paymentMethods: [MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed.PaymentMethods]? = nil
        ) {
            self.paymentTypes = paymentTypes
            self.paymentMethods = paymentMethods
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentTypes: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethods: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodsAllowed: Hashable, Sendable, JSON.Coded {
        public var paymentTypes: [MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed.PaymentTypes]?
        public var paymentMethods: [MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed.PaymentMethods]?

        public init(
            paymentTypes: [MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed.PaymentTypes]? = nil,
            paymentMethods: [MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed.PaymentMethods]? = nil
        ) {
            self.paymentTypes = paymentTypes
            self.paymentMethods = paymentMethods
        }
    }
}
