public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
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
