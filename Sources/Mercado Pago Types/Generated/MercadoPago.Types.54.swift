public import JSON
public import JSON_Decimal
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var categoryId: String?
        public var quantity: Int64?
        public var unitPrice: JSON.Decimal?

        public init(id: String? = nil, title: String? = nil, description: String? = nil, categoryId: String? = nil, quantity: Int64? = nil, unitPrice: JSON.Decimal? = nil) {
            self.id = id
            self.title = title
            self.description = description
            self.categoryId = categoryId
            self.quantity = quantity
            self.unitPrice = unitPrice
        }
    }
}
