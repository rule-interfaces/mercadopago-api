public import Coder
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var paymentId: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var amount: JSON.Decimal?
        public var source: MercadoPago.Refund.Source?
        public var refundMode: MercadoPago.Refund.RefundMode?
        public var status: MercadoPago.Refund.Status?
        public var metadata: JSON?
        public var uniqueSequenceNumber: String?
        public var adjustmentAmount: JSON.Decimal?
        public var reason: String?
        public var label: String?
        public var partitionDetails: [JSON]?

        public init(
            id: Int64? = nil,
            paymentId: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            amount: JSON.Decimal? = nil,
            source: MercadoPago.Refund.Source? = nil,
            refundMode: MercadoPago.Refund.RefundMode? = nil,
            status: MercadoPago.Refund.Status? = nil,
            metadata: JSON? = nil,
            uniqueSequenceNumber: String? = nil,
            adjustmentAmount: JSON.Decimal? = nil,
            reason: String? = nil,
            label: String? = nil,
            partitionDetails: [JSON]? = nil
        ) {
            self.id = id
            self.paymentId = paymentId
            self.dateCreated = dateCreated
            self.amount = amount
            self.source = source
            self.refundMode = refundMode
            self.status = status
            self.metadata = metadata
            self.uniqueSequenceNumber = uniqueSequenceNumber
            self.adjustmentAmount = adjustmentAmount
            self.reason = reason
            self.label = label
            self.partitionDetails = partitionDetails
        }
    }
}

extension MercadoPago.Refund.RefundMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "instant": .instant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .instant: "instant"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Refund.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "in_process": .inProcess
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .inProcess: "in_process"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Refund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: String?

        public init(id: String? = nil, name: String? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension MercadoPago.Refund {
    public enum RefundMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case instant
        case other(String)
    }
}

extension MercadoPago.Refund {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case inProcess
        case rejected
        case other(String)
    }
}
