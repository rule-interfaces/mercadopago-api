public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var transactions: MercadoPagoContracts.API.V1.Orders.Transactions { get }
            func list(_ query: MercadoPagoContracts.API.V1.Orders.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.OrderSearchResult
            func create(
                _ headers: MercadoPagoContracts.API.V1.Orders.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V1.Orders.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPago.Order
            func cancel(orderId: String, _ headers: MercadoPagoContracts.API.V1.Orders.Request.CancelHeaders) async throws(MercadoPago.Failure) -> MercadoPago.Order
            func process(orderId: String, _ headers: MercadoPagoContracts.API.V1.Orders.Request.ProcessHeaders) async throws(MercadoPago.Failure) -> MercadoPago.Order
            func capture(orderId: String, _ headers: MercadoPagoContracts.API.V1.Orders.Request.CaptureHeaders) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V1.Orders.Reply.Capture
            func refund(
                orderId: String,
                _ headers: MercadoPagoContracts.API.V1.Orders.Request.RefundHeaders,
                _ request: MercadoPagoContracts.API.V1.Orders.Request.Refund
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V1.Orders.Reply.Refund
            func get(orderId: String) async throws(MercadoPago.Failure) -> MercadoPago.Order
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/orders"
        HTTP.Query.form(MercadoPagoContracts.API.V1.Orders.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/orders"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Orders.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.Orders.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/orders"
        \.orderId
        "cancel"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Orders.Request.CancelHeaders.self)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Process: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/orders"
        \.orderId
        "process"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Orders.Request.ProcessHeaders.self)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Capture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/orders"
        \.orderId
        "capture"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Orders.Request.CaptureHeaders.self)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/orders"
        \.orderId
        "refund"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Orders.Request.RefundHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.Orders.Request.Refund.self)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/orders"
        \.orderId
    }
}

extension MercadoPagoContracts.API.V1.Orders {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalReference: String?
        public var type: String?
        public var status: MercadoPagoContracts.API.V1.Orders.Request.ListQuery.Status?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalReference: String? = nil,
            type: String? = nil,
            status: MercadoPagoContracts.API.V1.Orders.Request.ListQuery.Status? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.beginDate = beginDate
            self.endDate = endDate
            self.externalReference = externalReference
            self.type = type
            self.status = status
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: MercadoPagoContracts.API.V1.Orders.Request.Create.TypeValue
        public var totalAmount: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var payer: MercadoPago.OrderPayer
        public var processingMode: MercadoPagoContracts.API.V1.Orders.Request.Create.ProcessingMode?
        public var captureMode: MercadoPagoContracts.API.V1.Orders.Request.Create.CaptureMode?
        public var externalReference: String?
        public var description: String?
        public var transactions: MercadoPago.OrderTransactions?
        public var config: MercadoPago.OrderConfig?
        public var items: [MercadoPago.OrderItem]?
        public var shipment: MercadoPago.OrderShipment?
        public var additionalInfo: MercadoPagoContracts.API.V1.Orders.Request.Create.AdditionalInfo?
        public var integrationData: MercadoPagoContracts.API.V1.Orders.Request.Create.IntegrationData?

        @inline(never)
        public init(
            totalAmount: Coder::Coder.Text<Decimal::Decimal.Format128>,
            payer: MercadoPago.OrderPayer,
            processingMode: MercadoPagoContracts.API.V1.Orders.Request.Create.ProcessingMode? = nil,
            captureMode: MercadoPagoContracts.API.V1.Orders.Request.Create.CaptureMode? = nil,
            externalReference: String? = nil,
            description: String? = nil,
            transactions: MercadoPago.OrderTransactions? = nil,
            config: MercadoPago.OrderConfig? = nil,
            items: [MercadoPago.OrderItem]? = nil,
            shipment: MercadoPago.OrderShipment? = nil,
            additionalInfo: MercadoPagoContracts.API.V1.Orders.Request.Create.AdditionalInfo? = nil,
            integrationData: MercadoPagoContracts.API.V1.Orders.Request.Create.IntegrationData? = nil
        ) {
            self.totalAmount = totalAmount
            self.payer = payer
            self.processingMode = processingMode
            self.captureMode = captureMode
            self.externalReference = externalReference
            self.description = description
            self.transactions = transactions
            self.config = config
            self.items = items
            self.shipment = shipment
            self.additionalInfo = additionalInfo
            self.integrationData = integrationData
            self.type = .online
        }

        private init(
            type: MercadoPagoContracts.API.V1.Orders.Request.Create.TypeValue,
            totalAmount: Coder::Coder.Text<Decimal::Decimal.Format128>,
            payer: MercadoPago.OrderPayer,
            processingMode: MercadoPagoContracts.API.V1.Orders.Request.Create.ProcessingMode?,
            captureMode: MercadoPagoContracts.API.V1.Orders.Request.Create.CaptureMode?,
            externalReference: String?,
            description: String?,
            transactions: MercadoPago.OrderTransactions?,
            config: MercadoPago.OrderConfig?,
            items: [MercadoPago.OrderItem]?,
            shipment: MercadoPago.OrderShipment?,
            additionalInfo: MercadoPagoContracts.API.V1.Orders.Request.Create.AdditionalInfo?,
            integrationData: MercadoPagoContracts.API.V1.Orders.Request.Create.IntegrationData?
        ) {
            self.type = type
            self.totalAmount = totalAmount
            self.payer = payer
            self.processingMode = processingMode
            self.captureMode = captureMode
            self.externalReference = externalReference
            self.description = description
            self.transactions = transactions
            self.config = config
            self.items = items
            self.shipment = shipment
            self.additionalInfo = additionalInfo
            self.integrationData = integrationData
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request {
    public struct ProcessHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request {
    public struct CaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request {
    public struct RefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var transactions: [MercadoPagoContracts.API.V1.Orders.Request.Refund.Transactions]?

        public init(transactions: [MercadoPagoContracts.API.V1.Orders.Request.Refund.Transactions]? = nil) {
            self.transactions = transactions
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V1.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capture: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: String?
        public var statusDetail: String?
        public var transactions: JSON?

        public init(id: String? = nil, status: String? = nil, statusDetail: String? = nil, transactions: JSON? = nil) {
            self.id = id
            self.status = status
            self.statusDetail = statusDetail
            self.transactions = transactions
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: String?
        public var statusDetail: String?
        public var transactions: JSON?

        public init(id: String? = nil, status: String? = nil, statusDetail: String? = nil, transactions: JSON? = nil) {
            self.id = id
            self.status = status
            self.statusDetail = statusDetail
            self.transactions = transactions
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.V1.Orders.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case processed
        case actionRequired = "action_required"
        case processing
        case canceled
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Orders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create.ProcessingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create.CaptureMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            case "automatic_async": .automaticAsync
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .automaticAsync: "automatic_async"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create.AdditionalInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String?

        public init(ipAddress: String? = nil) {
            self.ipAddress = ipAddress
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case online
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create {
    public enum ProcessingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create {
    public enum CaptureMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case automaticAsync
        case other(String)
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalInfo: Hashable, Sendable, JSON.Coded {
        public var payer: MercadoPagoContracts.API.V1.Orders.Request.Create.AdditionalInfo.Payer?

        public init(payer: MercadoPagoContracts.API.V1.Orders.Request.Create.AdditionalInfo.Payer? = nil) {
            self.payer = payer
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationData: Hashable, Sendable, JSON.Coded {
        public var platformId: String?
        public var sponsorId: Int64?

        public init(platformId: String? = nil, sponsorId: Int64? = nil) {
            self.platformId = platformId
            self.sponsorId = sponsorId
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.CancelHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Orders.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.ProcessHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Orders.Request.ProcessHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.CaptureHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Orders.Request.CaptureHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.RefundHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Orders.Request.RefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Orders.Request.Refund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transactions: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var amount: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(id: String? = nil, amount: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.id = id
            self.amount = amount
        }
    }
}
