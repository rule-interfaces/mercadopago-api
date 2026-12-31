public import Coder
public import IETF_RFC_9562
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Order {
    public struct Transaction: Sendable {
        package let contract: MercadoPagoContracts.API
        package let orderId: String
        package let transactionId: String
    }
}

extension MercadoPago.Path.V1.Order {
    public func transaction(_ transactionId: String) -> MercadoPago.Path.V1.Order.Transaction { .init(contract: contract, orderId: orderId, transactionId: transactionId) }
}

extension MercadoPago.Path.V1.Order.Transaction {
    public func update(
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        paymentMethod: MercadoPago.OrderPaymentMethod? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.OrderTransactionPayment {
        try await self.contract.v1.orders.transactions.update(
            orderId: self.orderId,
            transactionId: self.transactionId,
            MercadoPagoContracts.API.V1.Orders.Transactions.Request.UpdateHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.Orders.Transactions.Request.Update(paymentMethod: paymentMethod)
        )
    }

    public func delete() async throws(MercadoPago.Failure) { try await self.contract.v1.orders.transactions.delete(orderId: self.orderId, transactionId: self.transactionId) }
}
