public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimSearchResult: Hashable, Sendable, JSON.Coded {
        public var paging: MercadoPago.Pagination?
        public var results: [MercadoPago.Claim]?

        public init(paging: MercadoPago.Pagination? = nil, results: [MercadoPago.Claim]? = nil) {
            self.paging = paging
            self.results = results
        }
    }
}
