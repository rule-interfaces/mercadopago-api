public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var payerId: Int64?
        public var payerEmail: Coder::Coder.Text<Email::Email.Address>?
        public var preapprovalPlanId: String?
        public var reason: String?
        public var externalReference: String?
        public var status: MercadoPago.Subscription.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var autoRecurring: MercadoPago.AutoRecurring?
        public var summarized: MercadoPago.Subscription.Summarized?
        public var nextPaymentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var paymentMethodId: String?
        public var cardId: Int64?
        public var initPoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: String? = nil,
            payerId: Int64? = nil,
            payerEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            preapprovalPlanId: String? = nil,
            reason: String? = nil,
            externalReference: String? = nil,
            status: MercadoPago.Subscription.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            autoRecurring: MercadoPago.AutoRecurring? = nil,
            summarized: MercadoPago.Subscription.Summarized? = nil,
            nextPaymentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paymentMethodId: String? = nil,
            cardId: Int64? = nil,
            initPoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.payerId = payerId
            self.payerEmail = payerEmail
            self.preapprovalPlanId = preapprovalPlanId
            self.reason = reason
            self.externalReference = externalReference
            self.status = status
            self.dateCreated = dateCreated
            self.lastModified = lastModified
            self.autoRecurring = autoRecurring
            self.summarized = summarized
            self.nextPaymentDate = nextPaymentDate
            self.paymentMethodId = paymentMethodId
            self.cardId = cardId
            self.initPoint = initPoint
        }
    }
}

extension MercadoPago.Subscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "authorized": .authorized
            case "paused": .paused
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .authorized: "authorized"
        case .paused: "paused"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Subscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case authorized
        case paused
        case cancelled
        case other(String)
    }
}

extension MercadoPago.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summarized: Hashable, Sendable, JSON.Coded {
        public var quotas: Int64?
        public var chargedQuantity: Int64?
        public var pendingChargeQuantity: Int64?
        public var chargedAmount: JSON.Decimal?
        public var pendingChargeAmount: JSON.Decimal?

        public init(quotas: Int64? = nil, chargedQuantity: Int64? = nil, pendingChargeQuantity: Int64? = nil, chargedAmount: JSON.Decimal? = nil, pendingChargeAmount: JSON.Decimal? = nil) {
            self.quotas = quotas
            self.chargedQuantity = chargedQuantity
            self.pendingChargeQuantity = pendingChargeQuantity
            self.chargedAmount = chargedAmount
            self.pendingChargeAmount = pendingChargeAmount
        }
    }
}
