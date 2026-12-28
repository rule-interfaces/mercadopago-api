public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportTask: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: MercadoPago.ReportTask.Status?
        public var beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: String? = nil,
            status: MercadoPago.ReportTask.Status? = nil,
            beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            downloadUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.status = status
            self.beginDate = beginDate
            self.endDate = endDate
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.downloadUrl = downloadUrl
        }
    }
}

extension MercadoPago.ReportTask.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "done": .done
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .done: "done"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension MercadoPago.ReportTask {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case done
        case failed
        case other(String)
    }
}
