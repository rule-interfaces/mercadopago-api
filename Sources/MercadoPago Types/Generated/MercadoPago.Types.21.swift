public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderShipment: Hashable, Sendable, JSON.Coded {
        public var address: MercadoPago.OrderShipment.Address?

        public init(address: MercadoPago.OrderShipment.Address? = nil) {
            self.address = address
        }
    }
}

extension MercadoPago.OrderShipment {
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
