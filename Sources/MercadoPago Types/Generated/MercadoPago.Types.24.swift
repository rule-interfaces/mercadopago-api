public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var customerId: String?
        public var firstSixDigits: String?
        public var lastFourDigits: String?
        public var expirationMonth: Int64?
        public var expirationYear: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cardholder: MercadoPago.Card.Cardholder?
        public var paymentMethod: MercadoPago.Card.PaymentMethod?
        public var issuer: MercadoPago.Card.Issuer?
        public var securityCode: MercadoPago.Card.SecurityCode?

        public init(
            id: String? = nil,
            customerId: String? = nil,
            firstSixDigits: String? = nil,
            lastFourDigits: String? = nil,
            expirationMonth: Int64? = nil,
            expirationYear: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cardholder: MercadoPago.Card.Cardholder? = nil,
            paymentMethod: MercadoPago.Card.PaymentMethod? = nil,
            issuer: MercadoPago.Card.Issuer? = nil,
            securityCode: MercadoPago.Card.SecurityCode? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.firstSixDigits = firstSixDigits
            self.lastFourDigits = lastFourDigits
            self.expirationMonth = expirationMonth
            self.expirationYear = expirationYear
            self.dateCreated = dateCreated
            self.dateLastUpdated = dateLastUpdated
            self.cardholder = cardholder
            self.paymentMethod = paymentMethod
            self.issuer = issuer
            self.securityCode = securityCode
        }
    }
}

extension MercadoPago.Card.SecurityCode.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mandatory": .mandatory
            case "optional": .optional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mandatory: "mandatory"
        case .optional: "optional"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Card.SecurityCode {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mandatory
        case optional
        case other(String)
    }
}

extension MercadoPago.Card {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cardholder: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var identification: MercadoPago.Identification?

        public init(name: String? = nil, identification: MercadoPago.Identification? = nil) {
            self.name = name
            self.identification = identification
        }
    }
}

extension MercadoPago.Card {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var paymentTypeId: String?
        public var thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(id: String? = nil, name: String? = nil, paymentTypeId: String? = nil, thumbnail: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.id = id
            self.name = name
            self.paymentTypeId = paymentTypeId
            self.thumbnail = thumbnail
        }
    }
}

extension MercadoPago.Card {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issuer: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension MercadoPago.Card {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCode: Hashable, Sendable, JSON.Coded {
        public var mode: MercadoPago.Card.SecurityCode.Mode?
        public var length: Int64?

        public init(mode: MercadoPago.Card.SecurityCode.Mode? = nil, length: Int64? = nil) {
            self.mode = mode
            self.length = length
        }
    }
}
