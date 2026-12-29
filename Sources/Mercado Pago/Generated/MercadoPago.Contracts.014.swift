public import Coder
public import Email
import Email_JSON
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            var search: MercadoPagoContracts.API.V1.Customers.Search { get }
            var cards: MercadoPagoContracts.API.V1.Customers.Cards { get }
            var addresses: MercadoPagoContracts.API.V1.Customers.Addresses { get }
            func create(_ request: MercadoPagoContracts.API.V1.Customers.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.Customer
            func get(customerId: String) async throws(MercadoPago.Failure) -> MercadoPago.Customer
            func update(customerId: String, _ request: MercadoPagoContracts.API.V1.Customers.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.Customer
            func delete(customerId: String) async throws(MercadoPago.Failure) -> MercadoPago.Customer
        }
    }
}

extension MercadoPagoContracts.API.V1.Customers: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        HTTP.Body.json(MercadoPagoContracts.API.V1.Customers.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Customers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/customers/search")
        "v1/customers"
        \.customerId
    }
}

extension MercadoPagoContracts.API.V1.Customers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/customers"
        \.customerId
        HTTP.Body.json(MercadoPagoContracts.API.V1.Customers.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.V1.Customers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/customers"
        \.customerId
    }
}

extension MercadoPagoContracts.API.V1.Customers {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?
        public var phone: MercadoPago.Phone?
        public var identification: MercadoPago.Identification?
        public var address: MercadoPago.Address?
        public var description: String?
        public var metadata: JSON?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: MercadoPago.Phone? = nil,
            identification: MercadoPago.Identification? = nil,
            address: MercadoPago.Address? = nil,
            description: String? = nil,
            metadata: JSON? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.identification = identification
            self.address = address
            self.description = description
            self.metadata = metadata
        }
    }
}

extension MercadoPagoContracts.API.V1.Customers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?
        public var phone: MercadoPago.Phone?
        public var identification: MercadoPago.Identification?
        public var address: MercadoPago.Address?
        public var description: String?
        public var metadata: JSON?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: MercadoPago.Phone? = nil,
            identification: MercadoPago.Identification? = nil,
            address: MercadoPago.Address? = nil,
            description: String? = nil,
            metadata: JSON? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.identification = identification
            self.address = address
            self.description = description
            self.metadata = metadata
        }
    }
}
