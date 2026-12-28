public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimEvidence: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: MercadoPago.ClaimEvidence.TypeValue?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fileName: String?

        public init(id: String? = nil, type: MercadoPago.ClaimEvidence.TypeValue? = nil, dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, fileName: String? = nil) {
            self.id = id
            self.type = type
            self.dateCreated = dateCreated
            self.fileName = fileName
        }
    }
}

extension MercadoPago.ClaimEvidence.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tracking_code": .trackingCode
            case "photo": .photo
            case "invoice": .invoice
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trackingCode: "tracking_code"
        case .photo: "photo"
        case .invoice: "invoice"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension MercadoPago.ClaimEvidence {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trackingCode
        case photo
        case invoice
        case other
        case otherValue(String)
    }
}
