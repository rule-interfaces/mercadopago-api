public import JSON
public import JSON_Decimal
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var quantity: Int64?
        public var unitPrice: JSON.Decimal?
        public var categoryId: String?

        public init(id: String? = nil, title: String? = nil, description: String? = nil, quantity: Int64? = nil, unitPrice: JSON.Decimal? = nil, categoryId: String? = nil) {
            self.id = id
            self.title = title
            self.description = description
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.categoryId = categoryId
        }
    }
}
