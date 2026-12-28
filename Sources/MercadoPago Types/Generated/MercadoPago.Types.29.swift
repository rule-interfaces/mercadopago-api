public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardToken: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var firstSixDigits: String?
        public var lastFourDigits: String?
        public var expirationMonth: Int64?
        public var expirationYear: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateDue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var luhnValidation: Bool?
        public var status: MercadoPago.CardToken.Status?
        public var cardId: String?
        public var cardholder: MercadoPago.CardToken.Cardholder?

        public init(
            id: String? = nil,
            firstSixDigits: String? = nil,
            lastFourDigits: String? = nil,
            expirationMonth: Int64? = nil,
            expirationYear: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateDue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            luhnValidation: Bool? = nil,
            status: MercadoPago.CardToken.Status? = nil,
            cardId: String? = nil,
            cardholder: MercadoPago.CardToken.Cardholder? = nil
        ) {
            self.id = id
            self.firstSixDigits = firstSixDigits
            self.lastFourDigits = lastFourDigits
            self.expirationMonth = expirationMonth
            self.expirationYear = expirationYear
            self.dateCreated = dateCreated
            self.dateDue = dateDue
            self.luhnValidation = luhnValidation
            self.status = status
            self.cardId = cardId
            self.cardholder = cardholder
        }
    }
}

extension MercadoPago.CardToken.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "used": .used
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .used: "used"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension MercadoPago.CardToken {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case used
        case expired
        case other(String)
    }
}

extension MercadoPago.CardToken {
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

extension MercadoPago.CardToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id.map { _ in "hidden" } as Any,
                "firstSixDigits": firstSixDigits as Any,
                "lastFourDigits": lastFourDigits as Any,
                "expirationMonth": expirationMonth as Any,
                "expirationYear": expirationYear as Any,
                "dateCreated": dateCreated as Any,
                "dateDue": dateDue as Any,
                "luhnValidation": luhnValidation as Any,
                "status": status as Any,
                "cardId": cardId as Any,
                "cardholder": cardholder as Any,
            ],
            displayStyle: .struct
        )
    }
}
