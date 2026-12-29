public import Coder
import Coder_Macros
public import Form
import Form_Decimal
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payouts: Payouts.Interface, Sendable {
        public protocol Interface {
            var transactions: MercadoPagoContracts.API.V1.Payouts.Transactions { get }
            func create(_ headers: MercadoPagoContracts.API.V1.Payouts.Request.CreateHeaders, _ request: MercadoPagoContracts.API.V1.Payouts.Request.Create) async throws(MercadoPago.Failure) -> JSON
        }
    }
}

extension MercadoPagoContracts.API.V1.Payouts: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Payouts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payouts"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Payouts.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.Payouts.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Payouts {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Payouts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Payouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var externalReference: String?
        public var transactions: [MercadoPagoContracts.API.V1.Payouts.Request.Create.Transactions]?

        public init(externalReference: String? = nil, transactions: [MercadoPagoContracts.API.V1.Payouts.Request.Create.Transactions]? = nil) {
            self.externalReference = externalReference
            self.transactions = transactions
        }
    }
}

extension MercadoPagoContracts.API.V1.Payouts.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Payouts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Payouts.Request.Create.Transactions.CurrencyId {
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

extension MercadoPagoContracts.API.V1.Payouts.Request.Create.Transactions {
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

extension MercadoPagoContracts.API.V1.Payouts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transactions: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal?
        public var currencyId: MercadoPagoContracts.API.V1.Payouts.Request.Create.Transactions.CurrencyId?
        public var paymentMethodId: String?
        public var beneficiary: JSON?

        public init(
            amount: JSON.Decimal? = nil,
            currencyId: MercadoPagoContracts.API.V1.Payouts.Request.Create.Transactions.CurrencyId? = nil,
            paymentMethodId: String? = nil,
            beneficiary: JSON? = nil
        ) {
            self.amount = amount
            self.currencyId = currencyId
            self.paymentMethodId = paymentMethodId
            self.beneficiary = beneficiary
        }
    }
}
