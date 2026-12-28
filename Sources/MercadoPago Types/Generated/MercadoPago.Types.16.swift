public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderSearchResult: Hashable, Sendable, JSON.Coded {
        public var data: [MercadoPago.Order]?
        public var paging: MercadoPago.OrderSearchResult.Paging?

        public init(data: [MercadoPago.Order]? = nil, paging: MercadoPago.OrderSearchResult.Paging? = nil) {
            self.data = data
            self.paging = paging
        }
    }
}

extension MercadoPago.OrderSearchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paging: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var limit: Int64?
        public var offset: Int64?

        public init(total: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.total = total
            self.limit = limit
            self.offset = offset
        }
    }
}
