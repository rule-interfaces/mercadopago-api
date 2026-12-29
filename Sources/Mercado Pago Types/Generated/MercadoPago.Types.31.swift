public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportListResult: Hashable, Sendable, JSON.Coded {
        public var paging: MercadoPago.Pagination?
        public var results: [MercadoPago.ReportEntry]?

        public init(paging: MercadoPago.Pagination? = nil, results: [MercadoPago.ReportEntry]? = nil) {
            self.paging = paging
            self.results = results
        }
    }
}
