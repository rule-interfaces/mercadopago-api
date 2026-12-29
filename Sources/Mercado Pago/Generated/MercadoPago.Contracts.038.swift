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
    public struct AdvancedPayments: AdvancedPayments.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: MercadoPagoContracts.API.V1.AdvancedPayments.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPago.AdvancedPayment
            func get(advancedPaymentId: Int64) async throws(MercadoPago.Failure) -> MercadoPago.AdvancedPayment
            func update(advancedPaymentId: Int64, _ request: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.AdvancedPayment
        }
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/advanced_payments"
        HTTP.Header.record(MercadoPagoContracts.API.V1.AdvancedPayments.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/advanced_payments"
        \.advancedPaymentId
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/advanced_payments"
        \.advancedPaymentId
        HTTP.Body.json(MercadoPagoContracts.API.V1.AdvancedPayments.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var xMeliSessionId: String?

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, xMeliSessionId: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
            self.xMeliSessionId = xMeliSessionId
        }
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var walletPayment: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create.WalletPayment?
        public var payer: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create.Payer?
        public var binaryMode: Bool?
        public var capture: Bool?

        public init(
            walletPayment: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create.WalletPayment? = nil,
            payer: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create.Payer? = nil,
            binaryMode: Bool? = nil,
            capture: Bool? = nil
        ) {
            self.walletPayment = walletPayment
            self.payer = payer
            self.binaryMode = binaryMode
            self.capture = capture
        }
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var capture: Bool?
        public var status: String?
        public var walletPayment: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Update.WalletPayment?

        public init(capture: Bool? = nil, status: String? = nil, walletPayment: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Update.WalletPayment? = nil) {
            self.capture = capture
            self.status = status
            self.walletPayment = walletPayment
        }
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key", "X-Meli-Session-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey, xMeliSessionId: values.xMeliSessionId)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey, xMeliSessionId: xMeliSessionId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("X-Meli-Session-Id")
        public var xMeliSessionId: String?

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, xMeliSessionId: String? = nil) {
            self.xIdempotencyKey = xIdempotencyKey
            self.xMeliSessionId = xMeliSessionId
        }
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create.Payer: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": token.map { _ in "hidden" } as Any,
                "typeToken": typeToken as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletPayment: Hashable, Sendable, JSON.Coded {
        public var transactionAmount: JSON.Decimal?
        public var description: String?
        public var externalReference: String?
        public var statementDescriptor: String?

        public init(transactionAmount: JSON.Decimal? = nil, description: String? = nil, externalReference: String? = nil, statementDescriptor: String? = nil) {
            self.transactionAmount = transactionAmount
            self.description = description
            self.externalReference = externalReference
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var typeToken: String?

        public init(token: String? = nil, typeToken: String? = nil) {
            self.token = token
            self.typeToken = typeToken
        }
    }
}

extension MercadoPagoContracts.API.V1.AdvancedPayments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletPayment: Hashable, Sendable, JSON.Coded {
        public var transactionAmount: JSON.Decimal?
        public var description: String?
        public var externalReference: String?

        public init(transactionAmount: JSON.Decimal? = nil, description: String? = nil, externalReference: String? = nil) {
            self.transactionAmount = transactionAmount
            self.description = description
            self.externalReference = externalReference
        }
    }
}
