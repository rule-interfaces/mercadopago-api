public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSearchResult: Hashable, Sendable, JSON.Coded {
        public var paging: MercadoPago.Pagination?
        public var results: [MercadoPago.Customer]?

        public init(paging: MercadoPago.Pagination? = nil, results: [MercadoPago.Customer]? = nil) {
            self.paging = paging
            self.results = results
        }
    }
}
