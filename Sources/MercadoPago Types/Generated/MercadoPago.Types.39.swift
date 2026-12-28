public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizedPaymentSearchResult: Hashable, Sendable, JSON.Coded {
        public var paging: MercadoPago.Pagination?
        public var results: [MercadoPago.AuthorizedPayment]?

        public init(paging: MercadoPago.Pagination? = nil, results: [MercadoPago.AuthorizedPayment]? = nil) {
            self.paging = paging
            self.results = results
        }
    }
}
