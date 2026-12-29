public import JSON
public import JSON_Decimal
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediationResolution: Hashable, Sendable, JSON.Coded {
        public var type: MercadoPago.MediationResolution.TypeValue?
        public var amount: JSON.Decimal?
        public var reason: String?

        public init(type: MercadoPago.MediationResolution.TypeValue? = nil, amount: JSON.Decimal? = nil, reason: String? = nil) {
            self.type = type
            self.amount = amount
            self.reason = reason
        }
    }
}

extension MercadoPago.MediationResolution.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "refund": .refund
            case "return": .`return`
            case "partial_refund": .partialRefund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refund: "refund"
        case .`return`: "return"
        case .partialRefund: "partial_refund"
        case .other(let value): value
        }
    }
}

extension MercadoPago.MediationResolution {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refund
        case `return`
        case partialRefund
        case other(String)
    }
}
