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

extension MercadoPagoContracts.API.V1.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func list(id: Int64) async throws(MercadoPago.Failure) -> [MercadoPago.Refund]
            func create(
                id: Int64,
                _ headers: MercadoPagoContracts.API.V1.Payments.Refunds.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V1.Payments.Refunds.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPago.Refund
            func get(id: Int64, refundId: Int64) async throws(MercadoPago.Failure) -> MercadoPago.Refund
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Refunds: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Payments.Refunds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payments"
        \.id
        "refunds"
    }
}

extension MercadoPagoContracts.API.V1.Payments.Refunds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payments"
        \.id
        "refunds"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Payments.Refunds.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.Payments.Refunds.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Payments.Refunds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payments"
        \.id
        "refunds"
        \.refundId
    }
}

extension MercadoPagoContracts.API.V1.Payments.Refunds {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Payments.Refunds.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Refunds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal?

        public init(amount: JSON.Decimal? = nil) {
            self.amount = amount
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Refunds.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Payments.Refunds.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
