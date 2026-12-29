public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimReason: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var description: String?
        public var type: MercadoPago.ClaimReason.TypeValue?

        public init(id: String? = nil, description: String? = nil, type: MercadoPago.ClaimReason.TypeValue? = nil) {
            self.id = id
            self.description = description
            self.type = type
        }
    }
}

extension MercadoPago.ClaimReason.TypeValue {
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

extension MercadoPago.ClaimReason {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediations
        case claims
        case other(String)
    }
}
