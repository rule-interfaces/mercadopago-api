public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Terminals.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Terminals.V1.List.Reply.Get
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.List: HTTP.Interface {}

extension MercadoPagoContracts.API.Terminals.V1.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "terminals/v1/list"
    }
}

extension MercadoPagoContracts.API.Terminals.V1.List {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Terminals.V1.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var terminals: [MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals]?

        public init(terminals: [MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals]? = nil) {
            self.terminals = terminals
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals.OperatingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PDV": .pdv
            case "STANDALONE": .standalone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pdv: "PDV"
        case .standalone: "STANDALONE"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals {
    public enum OperatingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdv
        case standalone
        case other(String)
    }
}

extension MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension MercadoPagoContracts.API.Terminals.V1.List.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Terminals: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var posId: Int64?
        public var storeId: String?
        public var operatingMode: MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals.OperatingMode?
        public var status: MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals.Status?

        public init(
            id: String? = nil,
            posId: Int64? = nil,
            storeId: String? = nil,
            operatingMode: MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals.OperatingMode? = nil,
            status: MercadoPagoContracts.API.Terminals.V1.List.Reply.Get.Terminals.Status? = nil
        ) {
            self.id = id
            self.posId = posId
            self.storeId = storeId
            self.operatingMode = operatingMode
            self.status = status
        }
    }
}
