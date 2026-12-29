public import Coder
import Coder_Macros
public import Form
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
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func update(
                orderId: String,
                transactionId: String,
                _ headers: MercadoPagoContracts.API.V1.Orders.Transactions.Request.UpdateHeaders,
                _ request: MercadoPagoContracts.API.V1.Orders.Transactions.Request.Update
            ) async throws(MercadoPago.Failure) -> MercadoPago.OrderTransactionPayment
            func delete(orderId: String, transactionId: String) async throws(MercadoPago.Failure)
            func create(
                orderId: String,
                _ headers: MercadoPagoContracts.API.V1.Orders.Transactions.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V1.Orders.Transactions.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V1.Orders.Transactions.Reply.Create
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/orders"
        \.orderId
        "transactions"
        \.transactionId
        HTTP.Header.record(MercadoPagoContracts.API.V1.Orders.Transactions.Request.UpdateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.Orders.Transactions.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/orders"
        \.orderId
        "transactions"
        \.transactionId
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/orders"
        \.orderId
        "transactions"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Orders.Transactions.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.Orders.Transactions.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var paymentMethod: MercadoPago.OrderPaymentMethod?

        public init(paymentMethod: MercadoPago.OrderPaymentMethod? = nil) {
            self.paymentMethod = paymentMethod
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var payments: [MercadoPago.OrderPayment]

        public init(payments: [MercadoPago.OrderPayment]) {
            self.payments = payments
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var payments: [MercadoPago.OrderTransactionPayment]?

        public init(payments: [MercadoPago.OrderTransactionPayment]? = nil) {
            self.payments = payments
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Request.UpdateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Orders.Transactions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}
