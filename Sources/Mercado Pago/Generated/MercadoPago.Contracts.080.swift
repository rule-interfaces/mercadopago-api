public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var search: MercadoPagoContracts.API.Users.Stores.Search { get }
            func create(userId: Int64, _ request: MercadoPagoContracts.API.Users.Stores.Request.Create) async throws(MercadoPago.Failure)
            func update(userId: Int64, id: String, _ request: MercadoPagoContracts.API.Users.Stores.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.Store
            func delete(userId: Int64, id: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Users.Stores: HTTP.Interface {}

extension MercadoPagoContracts.API.Users.Stores.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "users"
        \.userId
        "stores"
        HTTP.Body.json(MercadoPagoContracts.API.Users.Stores.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.Users.Stores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "users"
        \.userId
        "stores"
        \.id
        HTTP.Body.json(MercadoPagoContracts.API.Users.Stores.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.Users.Stores.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "users"
        \.userId
        "stores"
        \.id
    }
}

extension MercadoPagoContracts.API.Users.Stores {
    public enum Request {}
}

extension MercadoPagoContracts.API.Users.Stores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var businessHours: JSON?
        public var location: JSON?
        public var externalId: String?

        public init(name: String, businessHours: JSON? = nil, location: JSON? = nil, externalId: String? = nil) {
            self.name = name
            self.businessHours = businessHours
            self.location = location
            self.externalId = externalId
        }
    }
}

extension MercadoPagoContracts.API.Users.Stores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var externalId: String?
        public var businessHours: MercadoPagoContracts.API.Users.Stores.Request.Update.BusinessHours?
        public var location: MercadoPagoContracts.API.Users.Stores.Request.Update.Location?

        public init(
            name: String,
            externalId: String? = nil,
            businessHours: MercadoPagoContracts.API.Users.Stores.Request.Update.BusinessHours? = nil,
            location: MercadoPagoContracts.API.Users.Stores.Request.Update.Location? = nil
        ) {
            self.name = name
            self.externalId = externalId
            self.businessHours = businessHours
            self.location = location
        }
    }
}

extension MercadoPagoContracts.API.Users.Stores.Request.Update.BusinessHours {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Monday: Hashable, Sendable, JSON.Coded {
        public var open: String?
        public var close: String?

        public init(open: String? = nil, close: String? = nil) {
            self.open = open
            self.close = close
        }
    }
}

extension MercadoPagoContracts.API.Users.Stores.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessHours: Hashable, Sendable, JSON.Coded {
        public var monday: [MercadoPagoContracts.API.Users.Stores.Request.Update.BusinessHours.Monday]?

        public init(monday: [MercadoPagoContracts.API.Users.Stores.Request.Update.BusinessHours.Monday]? = nil) {
            self.monday = monday
        }
    }
}

extension MercadoPagoContracts.API.Users.Stores.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var streetNumber: String?
        public var streetName: String?
        public var cityName: String?
        public var stateName: String?
        public var zipCode: String?
        public var latitude: Double?
        public var longitude: Double?

        public init(
            streetNumber: String? = nil,
            streetName: String? = nil,
            cityName: String? = nil,
            stateName: String? = nil,
            zipCode: String? = nil,
            latitude: Double? = nil,
            longitude: Double? = nil
        ) {
            self.streetNumber = streetNumber
            self.streetName = streetName
            self.cityName = cityName
            self.stateName = stateName
            self.zipCode = zipCode
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}
