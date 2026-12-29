public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Terminals.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Create
            func get(actionId: String) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Get
            func cancel(actionId: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions: HTTP.Interface {}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "terminals/v1/actions"
        HTTP.Body.json(MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "terminals/v1/actions"
        \.actionId
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "terminals/v1/actions"
        \.actionId
        "cancel"
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions {
    public enum Request {}
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.TypeValue
        public var externalReference: String
        public var config: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.Config
        public var content: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.Content

        public init(
            type: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.TypeValue,
            externalReference: String,
            config: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.Config,
            content: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.Content
        ) {
            self.type = type
            self.externalReference = externalReference
            self.config = config
            self.content = content
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Create.Status?

        public init(id: String? = nil, status: MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Create.Status? = nil) {
            self.id = id
            self.status = status
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var status: MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Get.Status?
        public var externalReference: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            status: MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Get.Status? = nil,
            externalReference: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.externalReference = externalReference
            self.dateCreated = dateCreated
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRINT_INFO": .printInfo
            case "PRINT_DTE": .printDte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .printInfo: "PRINT_INFO"
        case .printDte: "PRINT_DTE"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case printInfo
        case printDte
        case other(String)
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var deviceId: String?

        public init(deviceId: String? = nil) {
            self.deviceId = deviceId
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var source: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dteData: String?

        public init(source: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, dteData: String? = nil) {
            self.source = source
            self.dteData = dteData
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "sent": .sent
            case "printed": .printed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .sent: "sent"
        case .printed: "printed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case sent
        case printed
        case failed
        case other(String)
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "sent": .sent
            case "printed": .printed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .sent: "sent"
        case .printed: "printed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case sent
        case printed
        case failed
        case other(String)
    }
}
