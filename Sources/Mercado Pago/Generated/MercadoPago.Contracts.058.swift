public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Point.IntegrationApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            var paymentIntents: MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents { get }
            var refund: MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund { get }
            func list() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices: HTTP.Interface {}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "point/integration-api/devices"
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var devices: [MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List.Devices]?

        public init(devices: [MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List.Devices]? = nil) {
            self.devices = devices
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List.Devices.OperatingMode {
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

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List.Devices {
    public enum OperatingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdv
        case standalone
        case other(String)
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Devices: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var posId: Int64?
        public var storeId: String?
        public var operatingMode: MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List.Devices.OperatingMode?

        public init(id: String? = nil, posId: Int64? = nil, storeId: String? = nil, operatingMode: MercadoPagoContracts.API.Point.IntegrationApi.Devices.Reply.List.Devices.OperatingMode? = nil) {
            self.id = id
            self.posId = posId
            self.storeId = storeId
            self.operatingMode = operatingMode
        }
    }
}
