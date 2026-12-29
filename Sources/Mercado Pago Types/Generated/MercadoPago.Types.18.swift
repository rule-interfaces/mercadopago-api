public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderTransactions: Hashable, Sendable, JSON.Coded {
        public var payments: [MercadoPago.OrderPayment]?

        public init(payments: [MercadoPago.OrderPayment]? = nil) {
            self.payments = payments
        }
    }
}
