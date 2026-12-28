public import JSON
public import JSON_Decimal
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceShipments: Hashable, Sendable, JSON.Coded {
        public var mode: MercadoPago.PreferenceShipments.Mode?
        public var freeShipping: Bool?
        public var receiverAddress: MercadoPago.Address?
        public var cost: JSON.Decimal?

        public init(mode: MercadoPago.PreferenceShipments.Mode? = nil, freeShipping: Bool? = nil, receiverAddress: MercadoPago.Address? = nil, cost: JSON.Decimal? = nil) {
            self.mode = mode
            self.freeShipping = freeShipping
            self.receiverAddress = receiverAddress
            self.cost = cost
        }
    }
}

extension MercadoPago.PreferenceShipments.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "me2": .me2
            case "not_specified": .notSpecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .me2: "me2"
        case .notSpecified: "not_specified"
        case .other(let value): value
        }
    }
}

extension MercadoPago.PreferenceShipments {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case me2
        case notSpecified
        case other(String)
    }
}
