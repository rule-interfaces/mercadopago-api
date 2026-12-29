public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            var installments: MercadoPagoContracts.API.V1.PaymentMethods.Installments { get }
            func list() async throws(MercadoPago.Failure) -> [MercadoPagoContracts.API.V1.PaymentMethods.Reply.List]
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.PaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_methods"
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var paymentTypeId: String?
        public var status: MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.Status?
        public var secureThumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var deferredCapture: MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.DeferredCapture?
        public var settings: JSON?
        public var additionalInfoNeeded: [String]?
        public var minAllowedAmount: JSON.Decimal?
        public var maxAllowedAmount: JSON.Decimal?
        public var accreditationTime: Int64?
        public var financialInstitutions: [MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.FinancialInstitutions]?
        public var processingModes: [MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.ProcessingModes]?

        public init(
            id: String? = nil,
            name: String? = nil,
            paymentTypeId: String? = nil,
            status: MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.Status? = nil,
            secureThumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            deferredCapture: MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.DeferredCapture? = nil,
            settings: JSON? = nil,
            additionalInfoNeeded: [String]? = nil,
            minAllowedAmount: JSON.Decimal? = nil,
            maxAllowedAmount: JSON.Decimal? = nil,
            accreditationTime: Int64? = nil,
            financialInstitutions: [MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.FinancialInstitutions]? = nil,
            processingModes: [MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.ProcessingModes]? = nil
        ) {
            self.id = id
            self.name = name
            self.paymentTypeId = paymentTypeId
            self.status = status
            self.secureThumbnail = secureThumbnail
            self.thumbnail = thumbnail
            self.deferredCapture = deferredCapture
            self.settings = settings
            self.additionalInfoNeeded = additionalInfoNeeded
            self.minAllowedAmount = minAllowedAmount
            self.maxAllowedAmount = maxAllowedAmount
            self.accreditationTime = accreditationTime
            self.financialInstitutions = financialInstitutions
            self.processingModes = processingModes
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.DeferredCapture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "supported": .supported
            case "unsupported": .unsupported
            case "does_not_apply": .doesNotApply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .supported: "supported"
        case .unsupported: "unsupported"
        case .doesNotApply: "does_not_apply"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Reply.List.ProcessingModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aggregator": .aggregator
            case "gateway": .gateway
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aggregator: "aggregator"
        case .gateway: "gateway"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Reply.List {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case other(String)
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Reply.List {
    public enum DeferredCapture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case supported
        case unsupported
        case doesNotApply
        case other(String)
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialInstitutions: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var description: String?

        public init(id: String? = nil, description: String? = nil) {
            self.id = id
            self.description = description
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Reply.List {
    public enum ProcessingModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggregator
        case gateway
        case other(String)
    }
}
