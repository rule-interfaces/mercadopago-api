public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPayer: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var id: String?
        public var identification: MercadoPago.Identification?
        public var type: MercadoPago.PaymentPayer.TypeValue?
        public var firstName: String?
        public var lastName: String?
        public var phone: MercadoPago.Phone?
        public var address: MercadoPago.Address?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            id: String? = nil,
            identification: MercadoPago.Identification? = nil,
            type: MercadoPago.PaymentPayer.TypeValue? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: MercadoPago.Phone? = nil,
            address: MercadoPago.Address? = nil
        ) {
            self.email = email
            self.id = id
            self.identification = identification
            self.type = type
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.address = address
        }
    }
}

extension MercadoPago.PaymentPayer.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "registered": .registered
            case "guest": .guest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .registered: "registered"
        case .guest: "guest"
        case .other(let value): value
        }
    }
}

extension MercadoPago.PaymentPayer {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case registered
        case guest
        case other(String)
    }
}
