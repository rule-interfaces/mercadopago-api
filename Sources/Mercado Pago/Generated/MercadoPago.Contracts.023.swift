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

extension MercadoPagoContracts.API.V1.TransactionIntents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Process: Process.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create
            ) async throws(MercadoPago.Failure) -> JSON
        }
    }
}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transaction-intents/process"
        HTTP.Header.record(MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var externalReference: String?
        public var pointOfInteraction: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create.PointOfInteraction?
        public var transaction: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create.Transaction?

        public init(
            externalReference: String? = nil,
            pointOfInteraction: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create.PointOfInteraction? = nil,
            transaction: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create.Transaction? = nil
        ) {
            self.externalReference = externalReference
            self.pointOfInteraction = pointOfInteraction
            self.transaction = transaction
        }
    }
}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointOfInteraction: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal?
        public var currencyId: String?
        public var receiver: JSON?

        public init(amount: JSON.Decimal? = nil, currencyId: String? = nil, receiver: JSON? = nil) {
            self.amount = amount
            self.currencyId = currencyId
            self.receiver = receiver
        }
    }
}
