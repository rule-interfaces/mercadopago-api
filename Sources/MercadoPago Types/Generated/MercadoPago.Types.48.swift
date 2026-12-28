public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimHistoryEntry: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        public var stage: String?
        public var changedBy: MercadoPago.ClaimHistoryEntry.ChangedBy?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, status: String? = nil, stage: String? = nil, changedBy: MercadoPago.ClaimHistoryEntry.ChangedBy? = nil) {
            self.date = date
            self.status = status
            self.stage = stage
            self.changedBy = changedBy
        }
    }
}

extension MercadoPago.ClaimHistoryEntry.ChangedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "buyer": .buyer
            case "seller": .seller
            case "system": .system
            case "mediator": .mediator
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyer: "buyer"
        case .seller: "seller"
        case .system: "system"
        case .mediator: "mediator"
        case .other(let value): value
        }
    }
}

extension MercadoPago.ClaimHistoryEntry {
    public enum ChangedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyer
        case seller
        case system
        case mediator
        case other(String)
    }
}
