public import Coder
public import Decimal
public import IETF_RFC_3339
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPayment: Hashable, Sendable, JSON.Coded {
        public var amount: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var paymentMethod: MercadoPago.OrderPaymentMethod
        public var expirationTime: String?
        public var dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            amount: Coder::Coder.Text<Decimal::Decimal.Format128>,
            paymentMethod: MercadoPago.OrderPaymentMethod,
            expirationTime: String? = nil,
            dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.amount = amount
            self.paymentMethod = paymentMethod
            self.expirationTime = expirationTime
            self.dateOfExpiration = dateOfExpiration
        }
    }
}
