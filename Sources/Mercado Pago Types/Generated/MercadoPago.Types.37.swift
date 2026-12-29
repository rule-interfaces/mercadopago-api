public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSearchResult: Hashable, Sendable, JSON.Coded {
        public var paging: MercadoPago.Pagination?
        public var results: [MercadoPago.Subscription]?

        public init(paging: MercadoPago.Pagination? = nil, results: [MercadoPago.Subscription]? = nil) {
            self.paging = paging
            self.results = results
        }
    }
}
