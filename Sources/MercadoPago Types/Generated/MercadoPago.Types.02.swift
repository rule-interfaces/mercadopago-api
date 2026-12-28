public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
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
