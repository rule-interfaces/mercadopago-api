public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointPaymentIntent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var deviceId: String?
        public var amount: Int64?
        public var status: MercadoPago.PointPaymentIntent.Status?
        public var state: String?

        public init(id: String? = nil, deviceId: String? = nil, amount: Int64? = nil, status: MercadoPago.PointPaymentIntent.Status? = nil, state: String? = nil) {
            self.id = id
            self.deviceId = deviceId
            self.amount = amount
            self.status = status
            self.state = state
        }
    }
}

extension MercadoPago.PointPaymentIntent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "on_terminal": .onTerminal
            case "processing": .processing
            case "processed": .processed
            case "abandoned": .abandoned
            case "cancelled": .cancelled
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .onTerminal: "on_terminal"
        case .processing: "processing"
        case .processed: "processed"
        case .abandoned: "abandoned"
        case .cancelled: "cancelled"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension MercadoPago.PointPaymentIntent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case onTerminal
        case processing
        case processed
        case abandoned
        case cancelled
        case error
        case other(String)
    }
}
