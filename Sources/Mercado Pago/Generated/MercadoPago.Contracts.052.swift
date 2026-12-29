import Coder_Macros
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Decimal
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V2.WalletConnect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discounts: Discounts.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts: HTTP.Interface {}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/wallet_connect/discounts"
        HTTP.Header.record(MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts {
    public enum Request {}
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xPayerToken: String

        public init(xPayerToken: String) {
            self.xPayerToken = xPayerToken
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var coupon: String
        public var amount: JSON.Decimal

        public init(coupon: String, amount: JSON.Decimal) {
            self.coupon = coupon
            self.amount = amount
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var transactionAmount: JSON.Decimal?
        public var currencyId: MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create.CurrencyId?
        public var legalTerms: String?
        public var discount: MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create.Discount?

        public init(
            transactionAmount: JSON.Decimal? = nil,
            currencyId: MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create.CurrencyId? = nil,
            legalTerms: String? = nil,
            discount: MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create.Discount? = nil
        ) {
            self.transactionAmount = transactionAmount
            self.currencyId = currencyId
            self.legalTerms = legalTerms
            self.discount = discount
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request.CreateHeaders {
    public static var names: [String] { ["x-payer-token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xPayerToken: values.xPayerToken)
    }

    public var values: Values { .init(xPayerToken: xPayerToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-payer-token")
        public var xPayerToken: String

        public init(xPayerToken: String) {
            self.xPayerToken = xPayerToken
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create.CurrencyId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARS": .ars
            case "BRL": .brl
            case "MXN": .mxn
            case "CLP": .clp
            case "COP": .cop
            case "PEN": .pen
            case "UYU": .uyu
            case "BOB": .bob
            case "PYG": .pyg
            case "USD": .usd
            case "CRC": .crc
            case "DOP": .dop
            case "HNL": .hnl
            case "NIO": .nio
            case "GTQ": .gtq
            case "VES": .ves
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ars: "ARS"
        case .brl: "BRL"
        case .mxn: "MXN"
        case .clp: "CLP"
        case .cop: "COP"
        case .pen: "PEN"
        case .uyu: "UYU"
        case .bob: "BOB"
        case .pyg: "PYG"
        case .usd: "USD"
        case .crc: "CRC"
        case .dop: "DOP"
        case .hnl: "HNL"
        case .nio: "NIO"
        case .gtq: "GTQ"
        case .ves: "VES"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create {
    public enum CurrencyId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ars
        case brl
        case mxn
        case clp
        case cop
        case pen
        case uyu
        case bob
        case pyg
        case usd
        case crc
        case dop
        case hnl
        case nio
        case gtq
        case ves
        case other(String)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discount: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal?
        public var type: String?
        public var couponId: String?

        public init(amount: JSON.Decimal? = nil, type: String? = nil, couponId: String? = nil) {
            self.amount = amount
            self.type = type
            self.couponId = couponId
        }
    }
}
