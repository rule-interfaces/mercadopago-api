public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimMessage: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var from: MercadoPago.ClaimMessage.From?
        public var message: String?
        public var attachments: [MercadoPago.ClaimMessage.Attachments]?

        public init(
            id: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            from: MercadoPago.ClaimMessage.From? = nil,
            message: String? = nil,
            attachments: [MercadoPago.ClaimMessage.Attachments]? = nil
        ) {
            self.id = id
            self.dateCreated = dateCreated
            self.from = from
            self.message = message
            self.attachments = attachments
        }
    }
}

extension MercadoPago.ClaimMessage.From.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complainant": .complainant
            case "respondent": .respondent
            case "mediator": .mediator
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complainant: "complainant"
        case .respondent: "respondent"
        case .mediator: "mediator"
        case .other(let value): value
        }
    }
}

extension MercadoPago.ClaimMessage.From {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complainant
        case respondent
        case mediator
        case other(String)
    }
}

extension MercadoPago.ClaimMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var userId: Int64?
        public var role: MercadoPago.ClaimMessage.From.Role?

        public init(userId: Int64? = nil, role: MercadoPago.ClaimMessage.From.Role? = nil) {
            self.userId = userId
            self.role = role
        }
    }
}

extension MercadoPago.ClaimMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var fileName: String?
        public var fileId: String?

        public init(fileName: String? = nil, fileId: String? = nil) {
            self.fileName = fileName
            self.fileId = fileId
        }
    }
}
