public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Claim: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var type: MercadoPago.Claim.TypeValue?
        public var stage: MercadoPago.Claim.Stage?
        public var status: MercadoPago.Claim.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resource: MercadoPago.Claim.Resource?
        public var reasonId: String?
        public var players: [MercadoPago.Claim.Players]?

        public init(
            id: Int64? = nil,
            type: MercadoPago.Claim.TypeValue? = nil,
            stage: MercadoPago.Claim.Stage? = nil,
            status: MercadoPago.Claim.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resource: MercadoPago.Claim.Resource? = nil,
            reasonId: String? = nil,
            players: [MercadoPago.Claim.Players]? = nil
        ) {
            self.id = id
            self.type = type
            self.stage = stage
            self.status = status
            self.dateCreated = dateCreated
            self.lastUpdated = lastUpdated
            self.resource = resource
            self.reasonId = reasonId
            self.players = players
        }
    }
}

extension MercadoPago.Claim.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mediations": .mediations
            case "claims": .claims
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mediations: "mediations"
        case .claims: "claims"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Claim.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "claim": .claim
            case "dispute": .dispute
            case "resolution": .resolution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .claim: "claim"
        case .dispute: "dispute"
        case .resolution: "resolution"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Claim.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opened": .opened
            case "closed": .closed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opened: "opened"
        case .closed: "closed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Claim.Resource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment": .payment
            case "shipment": .shipment
            case "order": .order
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payment: "payment"
        case .shipment: "shipment"
        case .order: "order"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Claim.Players.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complainant": .complainant
            case "respondent": .respondent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complainant: "complainant"
        case .respondent: "respondent"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Claim.Players {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complainant
        case respondent
        case other(String)
    }
}

extension MercadoPago.Claim {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediations
        case claims
        case other(String)
    }
}

extension MercadoPago.Claim {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case claim
        case dispute
        case resolution
        case other(String)
    }
}

extension MercadoPago.Claim {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opened
        case closed
        case cancelled
        case other(String)
    }
}

extension MercadoPago.Claim {
    public enum Resource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payment
        case shipment
        case order
        case other(String)
    }
}

extension MercadoPago.Claim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Players: Hashable, Sendable, JSON.Coded {
        public var role: MercadoPago.Claim.Players.Role?
        public var userId: Int64?
        public var availableActions: [String]?

        public init(role: MercadoPago.Claim.Players.Role? = nil, userId: Int64? = nil, availableActions: [String]? = nil) {
            self.role = role
            self.userId = userId
            self.availableActions = availableActions
        }
    }
}
