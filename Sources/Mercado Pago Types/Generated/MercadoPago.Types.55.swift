public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportEntry: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: MercadoPago.ReportEntry.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileName: String?

        public init(
            id: String? = nil,
            status: MercadoPago.ReportEntry.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileName: String? = nil
        ) {
            self.id = id
            self.status = status
            self.dateCreated = dateCreated
            self.dateLastUpdated = dateLastUpdated
            self.beginDate = beginDate
            self.endDate = endDate
            self.fileName = fileName
        }
    }
}

extension MercadoPago.ReportEntry.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension MercadoPago.ReportEntry {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case expired
        case other(String)
    }
}
