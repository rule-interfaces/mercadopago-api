public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentificationTypes: IdentificationTypes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(MercadoPago.Failure) -> [MercadoPagoContracts.API.V1.IdentificationTypes.Reply.List]
        }
    }
}

extension MercadoPagoContracts.API.V1.IdentificationTypes: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.IdentificationTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/identification_types"
    }
}

extension MercadoPagoContracts.API.V1.IdentificationTypes {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V1.IdentificationTypes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: MercadoPagoContracts.API.V1.IdentificationTypes.Reply.List.TypeValue?
        public var minLength: Int64?
        public var maxLength: Int64?

        public init(id: String? = nil, name: String? = nil, type: MercadoPagoContracts.API.V1.IdentificationTypes.Reply.List.TypeValue? = nil, minLength: Int64? = nil, maxLength: Int64? = nil) {
            self.id = id
            self.name = name
            self.type = type
            self.minLength = minLength
            self.maxLength = maxLength
        }
    }
}

extension MercadoPagoContracts.API.V1.IdentificationTypes.Reply.List.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "letter": .letter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .letter: "letter"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.IdentificationTypes.Reply.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case letter
        case other(String)
    }
}
