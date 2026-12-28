public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var externalId: String?
        public var businessHours: MercadoPago.Store.BusinessHours?
        public var location: MercadoPago.Store.Location?
        public var id: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            externalId: String? = nil,
            businessHours: MercadoPago.Store.BusinessHours? = nil,
            location: MercadoPago.Store.Location? = nil,
            id: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.externalId = externalId
            self.businessHours = businessHours
            self.location = location
            self.id = id
            self.dateCreated = dateCreated
            self.dateLastUpdated = dateLastUpdated
        }
    }
}

extension MercadoPago.Store.BusinessHours {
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

extension MercadoPago.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessHours: Hashable, Sendable, JSON.Coded {
        public var monday: [MercadoPago.Store.BusinessHours.Monday]?

        public init(monday: [MercadoPago.Store.BusinessHours.Monday]? = nil) {
            self.monday = monday
        }
    }
}

extension MercadoPago.Store {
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
