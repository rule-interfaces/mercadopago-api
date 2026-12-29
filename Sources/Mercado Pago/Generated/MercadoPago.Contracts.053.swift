import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V2.WalletConnect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Coupons: Coupons.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Coupons.Reply.Create
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons: HTTP.Interface {}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/wallet_connect/coupons"
        HTTP.Header.record(MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons {
    public enum Request {}
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xPayerToken: String

        public init(xPayerToken: String) {
            self.xPayerToken = xPayerToken
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: MercadoPagoContracts.API.V2.WalletConnect.Coupons.Reply.Create.Status?
        public var description: String?
        public var legalTerms: String?
        public var detail: JSON?

        public init(status: MercadoPagoContracts.API.V2.WalletConnect.Coupons.Reply.Create.Status? = nil, description: String? = nil, legalTerms: String? = nil, detail: JSON? = nil) {
            self.status = status
            self.description = description
            self.legalTerms = legalTerms
            self.detail = detail
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request.CreateHeaders {
    public static var names: [String] { ["x-payer-token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xPayerToken: values.xPayerToken)
    }

    public var values: Values { .init(xPayerToken: xPayerToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-payer-token")
        public var xPayerToken: String

        public init(xPayerToken: String) {
            self.xPayerToken = xPayerToken
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Coupons.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case expired
        case other(String)
    }
}
