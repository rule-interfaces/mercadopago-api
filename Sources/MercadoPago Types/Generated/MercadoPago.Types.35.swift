public import JSON
public import JSON_Decimal
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoRecurring: Hashable, Sendable, JSON.Coded {
        public var frequency: Int64
        public var frequencyType: MercadoPago.AutoRecurring.FrequencyType
        public var transactionAmount: JSON.Decimal
        public var currencyId: MercadoPago.AutoRecurring.CurrencyId
        public var freeTrial: MercadoPago.AutoRecurring.FreeTrial?
        public var repetitions: Int64?

        public init(
            frequency: Int64,
            frequencyType: MercadoPago.AutoRecurring.FrequencyType,
            transactionAmount: JSON.Decimal,
            currencyId: MercadoPago.AutoRecurring.CurrencyId,
            freeTrial: MercadoPago.AutoRecurring.FreeTrial? = nil,
            repetitions: Int64? = nil
        ) {
            self.frequency = frequency
            self.frequencyType = frequencyType
            self.transactionAmount = transactionAmount
            self.currencyId = currencyId
            self.freeTrial = freeTrial
            self.repetitions = repetitions
        }
    }
}

extension MercadoPago.AutoRecurring.FrequencyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "months": .months
            case "days": .days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .months: "months"
        case .days: "days"
        case .other(let value): value
        }
    }
}

extension MercadoPago.AutoRecurring.CurrencyId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARS": .ars
            case "BRL": .brl
            case "MXN": .mxn
            case "CLP": .clp
            case "COP": .cop
            case "PEN": .pen
            case "UYU": .uyu
            case "BOB": .bob
            case "PYG": .pyg
            case "USD": .usd
            case "CRC": .crc
            case "DOP": .dop
            case "HNL": .hnl
            case "NIO": .nio
            case "GTQ": .gtq
            case "VES": .ves
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ars: "ARS"
        case .brl: "BRL"
        case .mxn: "MXN"
        case .clp: "CLP"
        case .cop: "COP"
        case .pen: "PEN"
        case .uyu: "UYU"
        case .bob: "BOB"
        case .pyg: "PYG"
        case .usd: "USD"
        case .crc: "CRC"
        case .dop: "DOP"
        case .hnl: "HNL"
        case .nio: "NIO"
        case .gtq: "GTQ"
        case .ves: "VES"
        case .other(let value): value
        }
    }
}

extension MercadoPago.AutoRecurring.FreeTrial.FrequencyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "months": .months
            case "days": .days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .months: "months"
        case .days: "days"
        case .other(let value): value
        }
    }
}

extension MercadoPago.AutoRecurring.FreeTrial {
    public enum FrequencyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case months
        case days
        case other(String)
    }
}

extension MercadoPago.AutoRecurring {
    public enum FrequencyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case months
        case days
        case other(String)
    }
}

extension MercadoPago.AutoRecurring {
    public enum CurrencyId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ars
        case brl
        case mxn
        case clp
        case cop
        case pen
        case uyu
        case bob
        case pyg
        case usd
        case crc
        case dop
        case hnl
        case nio
        case gtq
        case ves
        case other(String)
    }
}

extension MercadoPago.AutoRecurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreeTrial: Hashable, Sendable, JSON.Coded {
        public var frequency: Int64?
        public var frequencyType: MercadoPago.AutoRecurring.FreeTrial.FrequencyType?

        public init(frequency: Int64? = nil, frequencyType: MercadoPago.AutoRecurring.FreeTrial.FrequencyType? = nil) {
            self.frequency = frequency
            self.frequencyType = frequencyType
        }
    }
}
