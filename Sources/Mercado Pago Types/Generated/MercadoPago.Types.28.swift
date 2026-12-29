public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?
        public var phone: MercadoPago.Phone?
        public var identification: MercadoPago.Identification?
        public var address: MercadoPago.Address?
        public var dateRegistered: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var metadata: JSON?
        public var cards: [MercadoPago.Card]?
        public var defaultCard: String?

        public init(
            id: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: MercadoPago.Phone? = nil,
            identification: MercadoPago.Identification? = nil,
            address: MercadoPago.Address? = nil,
            dateRegistered: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            metadata: JSON? = nil,
            cards: [MercadoPago.Card]? = nil,
            defaultCard: String? = nil
        ) {
            self.id = id
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.identification = identification
            self.address = address
            self.dateRegistered = dateRegistered
            self.dateCreated = dateCreated
            self.dateLastUpdated = dateLastUpdated
            self.description = description
            self.metadata = metadata
            self.cards = cards
            self.defaultCard = defaultCard
        }
    }
}
