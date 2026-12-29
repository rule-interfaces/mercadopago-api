public import Coder
import Coder_Macros
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var search: MercadoPagoContracts.API.V1.Payments.Search { get }
            var refunds: MercadoPagoContracts.API.V1.Payments.Refunds { get }
            var cancellations: MercadoPagoContracts.API.V1.Payments.Cancellations { get }
            func create(
                _ headers: MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V1.Payments.Request.Create
            ) async throws(MercadoPago.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MercadoPago.Payment>
            func get(id: Int64) async throws(MercadoPago.Failure) -> MercadoPago.Payment
            func update(id: Int64, _ request: MercadoPagoContracts.API.V1.Payments.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.Payment
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Payments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payments"
        HTTP.Header.record(MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V1.Payments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<MercadoPago.Payment.Codec>>, MercadoPago.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(MercadoPago.Payment.coder)), or: MercadoPago.Failure.refusal)
    }
}

extension MercadoPagoContracts.API.V1.Payments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/payments/search")
        "v1/payments"
        \.id
    }
}

extension MercadoPagoContracts.API.V1.Payments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/payments"
        \.id
        HTTP.Body.json(MercadoPagoContracts.API.V1.Payments.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.V1.Payments {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Payments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var transactionAmount: JSON.Decimal
        public var payer: MercadoPago.PaymentPayer
        public var token: String?
        public var description: String?
        public var installments: Int64?
        public var paymentMethodId: String?
        public var issuerId: String?
        public var capture: Bool?
        public var binaryMode: Bool?
        public var externalReference: String?
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statementDescriptor: String?
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var additionalInfo: MercadoPago.PaymentAdditionalInfo?
        public var applicationFee: JSON.Decimal?
        public var couponCode: String?
        public var couponAmount: JSON.Decimal?

        @inline(never)
        public init(
            transactionAmount: JSON.Decimal,
            payer: MercadoPago.PaymentPayer,
            token: String? = nil,
            description: String? = nil,
            installments: Int64? = nil,
            paymentMethodId: String? = nil,
            issuerId: String? = nil,
            capture: Bool? = nil,
            binaryMode: Bool? = nil,
            externalReference: String? = nil,
            notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statementDescriptor: String? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            additionalInfo: MercadoPago.PaymentAdditionalInfo? = nil,
            applicationFee: JSON.Decimal? = nil,
            couponCode: String? = nil,
            couponAmount: JSON.Decimal? = nil
        ) {
            self.transactionAmount = transactionAmount
            self.payer = payer
            self.token = token
            self.description = description
            self.installments = installments
            self.paymentMethodId = paymentMethodId
            self.issuerId = issuerId
            self.capture = capture
            self.binaryMode = binaryMode
            self.externalReference = externalReference
            self.notificationUrl = notificationUrl
            self.statementDescriptor = statementDescriptor
            self.callbackUrl = callbackUrl
            self.dateOfExpiration = dateOfExpiration
            self.metadata = metadata
            self.additionalInfo = additionalInfo
            self.applicationFee = applicationFee
            self.couponCode = couponCode
            self.couponAmount = couponAmount
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var capture: Bool?
        public var status: String?
        public var transactionAmount: JSON.Decimal?
        public var dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(capture: Bool? = nil, status: String? = nil, transactionAmount: JSON.Decimal? = nil, dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.capture = capture
            self.status = status
            self.transactionAmount = transactionAmount
            self.dateOfExpiration = dateOfExpiration
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders {
    public static var names: [String] { ["X-Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xIdempotencyKey: values.xIdempotencyKey)
    }

    public var values: Values { .init(xIdempotencyKey: xIdempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Idempotency-Key")
        public var xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.xIdempotencyKey = xIdempotencyKey
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "transactionAmount": transactionAmount as Any,
                "payer": payer as Any,
                "token": token.map { _ in "hidden" } as Any,
                "description": description as Any,
                "installments": installments as Any,
                "paymentMethodId": paymentMethodId as Any,
                "issuerId": issuerId as Any,
                "capture": capture as Any,
                "binaryMode": binaryMode as Any,
                "externalReference": externalReference as Any,
                "notificationUrl": notificationUrl as Any,
                "statementDescriptor": statementDescriptor as Any,
                "callbackUrl": callbackUrl as Any,
                "dateOfExpiration": dateOfExpiration as Any,
                "metadata": metadata as Any,
                "additionalInfo": additionalInfo as Any,
                "applicationFee": applicationFee as Any,
                "couponCode": couponCode as Any,
                "couponAmount": couponAmount as Any,
            ],
            displayStyle: .struct
        )
    }
}
