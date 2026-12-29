public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Terminals.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Setup: Setup.Interface, Sendable {
        public protocol Interface {
            func update(_ request: MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Setup: HTTP.Interface {}

extension MercadoPagoContracts.API.Terminals.V1.Setup.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "terminals/v1/setup"
        HTTP.Body.json(MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Setup {
    public enum Request {}
}

extension MercadoPagoContracts.API.Terminals.V1.Setup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var terminals: [MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update.Terminals]

        public init(terminals: [MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update.Terminals]) {
            self.terminals = terminals
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update.Terminals.OperatingMode {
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

extension MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update.Terminals {
    public enum OperatingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdv
        case standalone
        case other(String)
    }
}

extension MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Terminals: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var operatingMode: MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update.Terminals.OperatingMode

        public init(id: String, operatingMode: MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update.Terminals.OperatingMode) {
            self.id = id
            self.operatingMode = operatingMode
        }
    }
}
