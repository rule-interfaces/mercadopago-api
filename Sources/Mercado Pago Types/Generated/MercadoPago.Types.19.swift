public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderConfig: Hashable, Sendable, JSON.Coded {
        public var online: MercadoPago.OrderConfig.Online?

        public init(online: MercadoPago.OrderConfig.Online? = nil) {
            self.online = online
        }
    }
}

extension MercadoPago.OrderConfig.Online.TransactionSecurity.Validation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "supported": .supported
            case "required": .required
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .supported: "supported"
        case .required: "required"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension MercadoPago.OrderConfig.Online.TransactionSecurity.LiabilityShift {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "not_required": .notRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .notRequired: "not_required"
        case .other(let value): value
        }
    }
}

extension MercadoPago.OrderConfig.Online.TransactionSecurity {
    public enum Validation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case supported
        case required
        case never
        case other(String)
    }
}

extension MercadoPago.OrderConfig.Online.TransactionSecurity {
    public enum LiabilityShift: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case notRequired
        case other(String)
    }
}

extension MercadoPago.OrderConfig.Online {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionSecurity: Hashable, Sendable, JSON.Coded {
        public var validation: MercadoPago.OrderConfig.Online.TransactionSecurity.Validation?
        public var liabilityShift: MercadoPago.OrderConfig.Online.TransactionSecurity.LiabilityShift?

        public init(validation: MercadoPago.OrderConfig.Online.TransactionSecurity.Validation? = nil, liabilityShift: MercadoPago.OrderConfig.Online.TransactionSecurity.LiabilityShift? = nil) {
            self.validation = validation
            self.liabilityShift = liabilityShift
        }
    }
}

extension MercadoPago.OrderConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Online: Hashable, Sendable, JSON.Coded {
        public var transactionSecurity: MercadoPago.OrderConfig.Online.TransactionSecurity?
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(transactionSecurity: MercadoPago.OrderConfig.Online.TransactionSecurity? = nil, callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.transactionSecurity = transactionSecurity
            self.callbackUrl = callbackUrl
        }
    }
}
