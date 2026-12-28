public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPlanSearchResult: Hashable, Sendable, JSON.Coded {
        public var paging: MercadoPago.Pagination?
        public var results: [MercadoPago.SubscriptionPlan]?

        public init(paging: MercadoPago.Pagination? = nil, results: [MercadoPago.SubscriptionPlan]? = nil) {
            self.paging = paging
            self.results = results
        }
    }
}
