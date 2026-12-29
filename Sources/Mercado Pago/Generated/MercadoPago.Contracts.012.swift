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
    public struct Cards: Cards.Interface, Sendable {
        public protocol Interface {
            func list(customerId: String) async throws(MercadoPago.Failure) -> [MercadoPago.Card]
            func create(customerId: String, _ request: MercadoPagoContracts.API.V1.Customers.Cards.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.Card
            func get(customerId: String, cardId: String) async throws(MercadoPago.Failure) -> MercadoPago.Card
            func update(customerId: String, cardId: String, _ request: MercadoPagoContracts.API.V1.Customers.Cards.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.Card
            func delete(customerId: String, cardId: String) async throws(MercadoPago.Failure) -> MercadoPago.Card
        }
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Customers.Cards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customerId
        "cards"
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customerId
        "cards"
        HTTP.Body.json(MercadoPagoContracts.API.V1.Customers.Cards.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customerId
        "cards"
        \.cardId
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/customers"
        \.customerId
        "cards"
        \.cardId
        HTTP.Body.json(MercadoPagoContracts.API.V1.Customers.Cards.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/customers"
        \.customerId
        "cards"
        \.cardId
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Customers.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expirationMonth: Int64?
        public var expirationYear: Int64?
        public var cardholder: MercadoPagoContracts.API.V1.Customers.Cards.Request.Update.Cardholder?

        public init(expirationMonth: Int64? = nil, expirationYear: Int64? = nil, cardholder: MercadoPagoContracts.API.V1.Customers.Cards.Request.Update.Cardholder? = nil) {
            self.expirationMonth = expirationMonth
            self.expirationYear = expirationYear
            self.cardholder = cardholder
        }
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension MercadoPagoContracts.API.V1.Customers.Cards.Request.Update {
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
