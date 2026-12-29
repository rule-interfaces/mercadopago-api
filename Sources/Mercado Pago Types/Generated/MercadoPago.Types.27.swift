public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Phone: Hashable, Sendable, JSON.Coded {
        public var areaCode: String?
        public var number: String?

        public init(areaCode: String? = nil, number: String? = nil) {
            self.areaCode = areaCode
            self.number = number
        }
    }
}
