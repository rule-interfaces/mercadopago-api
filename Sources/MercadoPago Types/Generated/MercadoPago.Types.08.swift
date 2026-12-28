public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSearchResult: Hashable, Sendable, JSON.Coded {
        public var results: [MercadoPago.Payment]?
        public var paging: MercadoPago.Pagination?

        public init(results: [MercadoPago.Payment]? = nil, paging: MercadoPago.Pagination? = nil) {
            self.results = results
            self.paging = paging
        }
    }
}
