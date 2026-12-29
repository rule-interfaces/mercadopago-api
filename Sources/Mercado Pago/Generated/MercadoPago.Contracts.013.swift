public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addresses: Addresses.Interface, Sendable {
        public protocol Interface {
            func list(customerId: String) async throws(MercadoPago.Failure) -> [MercadoPago.Address]
            func create(customerId: String, _ request: MercadoPagoContracts.API.V1.Customers.Addresses.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.Address
            func get(customerId: String, addressId: String) async throws(MercadoPago.Failure) -> MercadoPago.Address
            func update(customerId: String, addressId: String, _ request: MercadoPagoContracts.API.V1.Customers.Addresses.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.Address
            func delete(customerId: String, addressId: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.V1.Customers.Addresses: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Customers.Addresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customerId
        "addresses"
    }
}

extension MercadoPagoContracts.API.V1.Customers.Addresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customerId
        "addresses"
        HTTP.Body.json(MercadoPagoContracts.API.V1.Customers.Addresses.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Customers.Addresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customerId
        "addresses"
        \.addressId
    }
}

extension MercadoPagoContracts.API.V1.Customers.Addresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/customers"
        \.customerId
        "addresses"
        \.addressId
        HTTP.Body.json(MercadoPagoContracts.API.V1.Customers.Addresses.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.V1.Customers.Addresses.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/customers"
        \.customerId
        "addresses"
        \.addressId
    }
}

extension MercadoPagoContracts.API.V1.Customers.Addresses {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Customers.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var zipCode: String?
        public var streetName: String?
        public var streetNumber: String?
        public var city: String?
        public var state: String?
        public var country: String?

        public init(zipCode: String? = nil, streetName: String? = nil, streetNumber: String? = nil, city: String? = nil, state: String? = nil, country: String? = nil) {
            self.zipCode = zipCode
            self.streetName = streetName
            self.streetNumber = streetNumber
            self.city = city
            self.state = state
            self.country = country
        }
    }
}

extension MercadoPagoContracts.API.V1.Customers.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var zipCode: String?
        public var streetName: String?
        public var streetNumber: String?
        public var city: String?
        public var state: String?
        public var country: String?

        public init(zipCode: String? = nil, streetName: String? = nil, streetNumber: String? = nil, city: String? = nil, state: String? = nil, country: String? = nil) {
            self.zipCode = zipCode
            self.streetName = streetName
            self.streetNumber = streetNumber
            self.city = city
            self.state = state
            self.country = country
        }
    }
}
