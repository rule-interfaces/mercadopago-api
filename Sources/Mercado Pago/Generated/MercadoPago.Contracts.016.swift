public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chargebacks: Chargebacks.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V1.Chargebacks.Reply.Get
            func update(id: String, _ request: MercadoPagoContracts.API.V1.Chargebacks.Request.Update) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.V1.Chargebacks: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Chargebacks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chargebacks"
        \.id
    }
}

extension MercadoPagoContracts.API.V1.Chargebacks.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/chargebacks"
        \.id
        HTTP.Body.json(MercadoPagoContracts.API.V1.Chargebacks.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.V1.Chargebacks {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Chargebacks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var files: [MercadoPagoContracts.API.V1.Chargebacks.Request.Update.Files]?

        public init(files: [MercadoPagoContracts.API.V1.Chargebacks.Request.Update.Files]? = nil) {
            self.files = files
        }
    }
}

extension MercadoPagoContracts.API.V1.Chargebacks {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V1.Chargebacks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var payments: [JSON]?
        public var currency: String?
        public var amount: JSON.Decimal?
        public var coverageApplied: Bool?
        public var coverageElegible: Bool?
        public var documentationRequired: Bool?
        public var documentationStatus: MercadoPagoContracts.API.V1.Chargebacks.Reply.Get.DocumentationStatus?
        public var documentation: JSON?
        public var dateDocumentationDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            payments: [JSON]? = nil,
            currency: String? = nil,
            amount: JSON.Decimal? = nil,
            coverageApplied: Bool? = nil,
            coverageElegible: Bool? = nil,
            documentationRequired: Bool? = nil,
            documentationStatus: MercadoPagoContracts.API.V1.Chargebacks.Reply.Get.DocumentationStatus? = nil,
            documentation: JSON? = nil,
            dateDocumentationDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.payments = payments
            self.currency = currency
            self.amount = amount
            self.coverageApplied = coverageApplied
            self.coverageElegible = coverageElegible
            self.documentationRequired = documentationRequired
            self.documentationStatus = documentationStatus
            self.documentation = documentation
            self.dateDocumentationDeadline = dateDocumentationDeadline
            self.dateCreated = dateCreated
            self.dateLastUpdated = dateLastUpdated
        }
    }
}

extension MercadoPagoContracts.API.V1.Chargebacks.Reply.Get.DocumentationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "not_supplied": .notSupplied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .notSupplied: "not_supplied"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.Chargebacks.Reply.Get {
    public enum DocumentationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case notSupplied
        case other(String)
    }
}

extension MercadoPagoContracts.API.V1.Chargebacks.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(name: String? = nil, description: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.name = name
            self.description = description
            self.url = url
        }
    }
}
