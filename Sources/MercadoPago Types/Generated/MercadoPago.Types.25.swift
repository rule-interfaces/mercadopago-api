public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identification: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var number: String?

        public init(type: String? = nil, number: String? = nil) {
            self.type = type
            self.number = number
        }
    }
}
