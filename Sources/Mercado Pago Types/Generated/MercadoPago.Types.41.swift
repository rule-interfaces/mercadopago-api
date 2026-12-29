public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantOrderSearchResult: Hashable, Sendable, JSON.Coded {
        public var elements: [MercadoPago.MerchantOrder]?
        public var nextOffset: Int64?
        public var total: Int64?

        public init(elements: [MercadoPago.MerchantOrder]? = nil, nextOffset: Int64? = nil, total: Int64? = nil) {
            self.elements = elements
            self.nextOffset = nextOffset
            self.total = total
        }
    }
}
