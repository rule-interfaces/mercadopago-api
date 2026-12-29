public import Coder
public import Email
import Email_JSON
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
    public struct Preapproval: Preapproval.Interface, Sendable {
        public protocol Interface {
            var search: MercadoPagoContracts.API.Preapproval.Search { get }
            var export: MercadoPagoContracts.API.Preapproval.Export { get }
            func create(_ request: MercadoPagoContracts.API.Preapproval.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.Subscription
            func get(id: String) async throws(MercadoPago.Failure) -> MercadoPago.Subscription
            func update(id: String, _ request: MercadoPagoContracts.API.Preapproval.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.Subscription
        }
    }
}

extension MercadoPagoContracts.API.Preapproval: HTTP.Interface {}

extension MercadoPagoContracts.API.Preapproval.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "preapproval"
        HTTP.Body.json(MercadoPagoContracts.API.Preapproval.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.Preapproval.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("preapproval/export", "preapproval/search")
        "preapproval"
        \.id
    }
}

extension MercadoPagoContracts.API.Preapproval.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "preapproval"
        \.id
        HTTP.Body.json(MercadoPagoContracts.API.Preapproval.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.Preapproval {
    public enum Request {}
}

extension MercadoPagoContracts.API.Preapproval.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reason: String
        public var payerEmail: Coder::Coder.Text<Email::Email.Address>
        public var autoRecurring: MercadoPago.AutoRecurring
        public var preapprovalPlanId: String?
        public var cardTokenId: String?
        public var backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var externalReference: String?
        public var status: MercadoPagoContracts.API.Preapproval.Request.Create.Status?

        public init(
            reason: String,
            payerEmail: Coder::Coder.Text<Email::Email.Address>,
            autoRecurring: MercadoPago.AutoRecurring,
            preapprovalPlanId: String? = nil,
            cardTokenId: String? = nil,
            backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            externalReference: String? = nil,
            status: MercadoPagoContracts.API.Preapproval.Request.Create.Status? = nil
        ) {
            self.reason = reason
            self.payerEmail = payerEmail
            self.autoRecurring = autoRecurring
            self.preapprovalPlanId = preapprovalPlanId
            self.cardTokenId = cardTokenId
            self.backUrl = backUrl
            self.externalReference = externalReference
            self.status = status
        }
    }
}

extension MercadoPagoContracts.API.Preapproval.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        public var externalReference: String?
        public var backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var autoRecurring: MercadoPago.AutoRecurring?
        public var cardTokenId: String?
        public var cardTokenIdSecondary: String?
        public var paymentMethodIdSecondary: String?
        public var status: MercadoPagoContracts.API.Preapproval.Request.Update.Status?

        public init(
            reason: String? = nil,
            externalReference: String? = nil,
            backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            autoRecurring: MercadoPago.AutoRecurring? = nil,
            cardTokenId: String? = nil,
            cardTokenIdSecondary: String? = nil,
            paymentMethodIdSecondary: String? = nil,
            status: MercadoPagoContracts.API.Preapproval.Request.Update.Status? = nil
        ) {
            self.reason = reason
            self.externalReference = externalReference
            self.backUrl = backUrl
            self.autoRecurring = autoRecurring
            self.cardTokenId = cardTokenId
            self.cardTokenIdSecondary = cardTokenIdSecondary
            self.paymentMethodIdSecondary = paymentMethodIdSecondary
            self.status = status
        }
    }
}

extension MercadoPagoContracts.API.Preapproval.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "authorized": .authorized
            case "paused": .paused
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .authorized: "authorized"
        case .paused: "paused"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Preapproval.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case authorized
        case paused
        case cancelled
        case other(String)
    }
}

extension MercadoPagoContracts.API.Preapproval.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "reason": reason as Any,
                "payerEmail": payerEmail as Any,
                "autoRecurring": autoRecurring as Any,
                "preapprovalPlanId": preapprovalPlanId as Any,
                "cardTokenId": cardTokenId.map { _ in "hidden" } as Any,
                "backUrl": backUrl as Any,
                "externalReference": externalReference as Any,
                "status": status as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MercadoPagoContracts.API.Preapproval.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "authorized": .authorized
            case "paused": .paused
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .authorized: "authorized"
        case .paused: "paused"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Preapproval.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case authorized
        case paused
        case cancelled
        case other(String)
    }
}

extension MercadoPagoContracts.API.Preapproval.Request.Update: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "reason": reason as Any,
                "externalReference": externalReference as Any,
                "backUrl": backUrl as Any,
                "autoRecurring": autoRecurring as Any,
                "cardTokenId": cardTokenId.map { _ in "hidden" } as Any,
                "cardTokenIdSecondary": cardTokenIdSecondary.map { _ in "hidden" } as Any,
                "paymentMethodIdSecondary": paymentMethodIdSecondary as Any,
                "status": status as Any,
            ],
            displayStyle: .struct
        )
    }
}
