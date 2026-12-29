public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferencePayer: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var surname: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: MercadoPago.Phone?
        public var identification: MercadoPago.Identification?
        public var address: MercadoPago.Address?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String? = nil,
            surname: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: MercadoPago.Phone? = nil,
            identification: MercadoPago.Identification? = nil,
            address: MercadoPago.Address? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.surname = surname
            self.email = email
            self.phone = phone
            self.identification = identification
            self.address = address
            self.dateCreated = dateCreated
        }
    }
}
