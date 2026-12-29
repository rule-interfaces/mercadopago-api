public import Coder
public import Decimal
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderTransactionPayment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var amount: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var paidAmount: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var referenceId: String?
        public var status: MercadoPago.OrderTransactionPayment.Status?
        public var statusDetail: MercadoPago.OrderTransactionPayment.StatusDetail?
        public var dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expirationTime: String?
        public var paymentMethod: MercadoPago.OrderTransactionPayment.PaymentMethod?

        public init(
            id: String? = nil,
            amount: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            paidAmount: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            referenceId: String? = nil,
            status: MercadoPago.OrderTransactionPayment.Status? = nil,
            statusDetail: MercadoPago.OrderTransactionPayment.StatusDetail? = nil,
            dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expirationTime: String? = nil,
            paymentMethod: MercadoPago.OrderTransactionPayment.PaymentMethod? = nil
        ) {
            self.id = id
            self.amount = amount
            self.paidAmount = paidAmount
            self.referenceId = referenceId
            self.status = status
            self.statusDetail = statusDetail
            self.dateOfExpiration = dateOfExpiration
            self.expirationTime = expirationTime
            self.paymentMethod = paymentMethod
        }
    }
}

extension MercadoPago.OrderTransactionPayment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "processed": .processed
            case "action_required": .actionRequired
            case "processing": .processing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .processed: "processed"
        case .actionRequired: "action_required"
        case .processing: "processing"
        case .other(let value): value
        }
    }
}

extension MercadoPago.OrderTransactionPayment.StatusDetail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accredited": .accredited
            case "waiting_capture": .waitingCapture
            case "created": .created
            case "pending_review_manual": .pendingReviewManual
            case "in_process": .inProcess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accredited: "accredited"
        case .waitingCapture: "waiting_capture"
        case .created: "created"
        case .pendingReviewManual: "pending_review_manual"
        case .inProcess: "in_process"
        case .other(let value): value
        }
    }
}

extension MercadoPago.OrderTransactionPayment.PaymentMethod.TransactionSecurity.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "success": .success
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .success: "success"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension MercadoPago.OrderTransactionPayment.PaymentMethod.TransactionSecurity {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case other(String)
    }
}

extension MercadoPago.OrderTransactionPayment.PaymentMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionSecurity: Hashable, Sendable, JSON.Coded {
        public var status: MercadoPago.OrderTransactionPayment.PaymentMethod.TransactionSecurity.Status?
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(status: MercadoPago.OrderTransactionPayment.PaymentMethod.TransactionSecurity.Status? = nil, redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.status = status
            self.redirectUrl = redirectUrl
        }
    }
}

extension MercadoPago.OrderTransactionPayment.PaymentMethod: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "type": type as Any,
                "token": token.map { _ in "hidden" } as Any,
                "installments": installments as Any,
                "statementDescriptor": statementDescriptor as Any,
                "ticketUrl": ticketUrl as Any,
                "barcodeContent": barcodeContent as Any,
                "reference": reference as Any,
                "verificationCode": verificationCode as Any,
                "financialInstitution": financialInstitution as Any,
                "redirectUrl": redirectUrl as Any,
                "digitableLine": digitableLine as Any,
                "qrCode": qrCode as Any,
                "qrCodeBase64": qrCodeBase64 as Any,
                "e2eId": e2eId as Any,
                "transactionSecurity": transactionSecurity as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MercadoPago.OrderTransactionPayment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case processed
        case actionRequired
        case processing
        case other(String)
    }
}

extension MercadoPago.OrderTransactionPayment {
    public enum StatusDetail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accredited
        case waitingCapture
        case created
        case pendingReviewManual
        case inProcess
        case other(String)
    }
}

extension MercadoPago.OrderTransactionPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var token: String?
        public var installments: Int64?
        public var statementDescriptor: String?
        public var ticketUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var barcodeContent: String?
        public var reference: String?
        public var verificationCode: String?
        public var financialInstitution: String?
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var digitableLine: String?
        public var qrCode: String?
        public var qrCodeBase64: String?
        public var e2eId: String?
        public var transactionSecurity: MercadoPago.OrderTransactionPayment.PaymentMethod.TransactionSecurity?

        public init(
            id: String? = nil,
            type: String? = nil,
            token: String? = nil,
            installments: Int64? = nil,
            statementDescriptor: String? = nil,
            ticketUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            barcodeContent: String? = nil,
            reference: String? = nil,
            verificationCode: String? = nil,
            financialInstitution: String? = nil,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            digitableLine: String? = nil,
            qrCode: String? = nil,
            qrCodeBase64: String? = nil,
            e2eId: String? = nil,
            transactionSecurity: MercadoPago.OrderTransactionPayment.PaymentMethod.TransactionSecurity? = nil
        ) {
            self.id = id
            self.type = type
            self.token = token
            self.installments = installments
            self.statementDescriptor = statementDescriptor
            self.ticketUrl = ticketUrl
            self.barcodeContent = barcodeContent
            self.reference = reference
            self.verificationCode = verificationCode
            self.financialInstitution = financialInstitution
            self.redirectUrl = redirectUrl
            self.digitableLine = digitableLine
            self.qrCode = qrCode
            self.qrCodeBase64 = qrCodeBase64
            self.e2eId = e2eId
            self.transactionSecurity = transactionSecurity
        }
    }
}
