public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPlan: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var reason: String?
        public var status: MercadoPago.SubscriptionPlan.Status?
        public var autoRecurring: MercadoPago.AutoRecurring?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var initPoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: String? = nil,
            reason: String? = nil,
            status: MercadoPago.SubscriptionPlan.Status? = nil,
            autoRecurring: MercadoPago.AutoRecurring? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            initPoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.reason = reason
            self.status = status
            self.autoRecurring = autoRecurring
            self.dateCreated = dateCreated
            self.lastModified = lastModified
            self.initPoint = initPoint
        }
    }
}

extension MercadoPago.SubscriptionPlan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension MercadoPago.SubscriptionPlan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
