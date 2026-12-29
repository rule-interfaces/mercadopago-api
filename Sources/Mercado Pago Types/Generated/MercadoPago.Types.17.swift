public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPayer: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var firstName: String?
        public var lastName: String?
        public var identification: MercadoPago.OrderPayer.Identification?
        public var phone: MercadoPago.OrderPayer.Phone?
        public var address: MercadoPago.OrderPayer.Address?
        public var entityType: MercadoPago.OrderPayer.EntityType?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            firstName: String? = nil,
            lastName: String? = nil,
            identification: MercadoPago.OrderPayer.Identification? = nil,
            phone: MercadoPago.OrderPayer.Phone? = nil,
            address: MercadoPago.OrderPayer.Address? = nil,
            entityType: MercadoPago.OrderPayer.EntityType? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.identification = identification
            self.phone = phone
            self.address = address
            self.entityType = entityType
        }
    }
}

extension MercadoPago.OrderPayer.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "association": .association
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .association: "association"
        case .other(let value): value
        }
    }
}

extension MercadoPago.OrderPayer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identification: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var number: String?

        public init(type: String? = nil, number: String? = nil) {
            self.type = type
            self.number = number
        }
    }
}

extension MercadoPago.OrderPayer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Phone: Hashable, Sendable, JSON.Coded {
        public var areaCode: String?
        public var number: String?

        public init(areaCode: String? = nil, number: String? = nil) {
            self.areaCode = areaCode
            self.number = number
        }
    }
}

extension MercadoPago.OrderPayer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var zipCode: String?
        public var streetName: String?
        public var streetNumber: String?
        public var neighborhood: String?
        public var city: String?
        public var state: String?
        public var complement: String?

        public init(zipCode: String? = nil, streetName: String? = nil, streetNumber: String? = nil, neighborhood: String? = nil, city: String? = nil, state: String? = nil, complement: String? = nil) {
            self.zipCode = zipCode
            self.streetName = streetName
            self.streetNumber = streetNumber
            self.neighborhood = neighborhood
            self.city = city
            self.state = state
            self.complement = complement
        }
    }
}

extension MercadoPago.OrderPayer {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case association
        case other(String)
    }
}
