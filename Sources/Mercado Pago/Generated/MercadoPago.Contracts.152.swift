public import Coder
public import IETF_RFC_9562
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Order {
    public struct Transactions: Sendable {
        package let contract: MercadoPagoContracts.API
        package let orderId: String
    }
}

extension MercadoPago.Path.V1.Order {
    public var transactions: MercadoPago.Path.V1.Order.Transactions { .init(contract: contract, orderId: orderId) }
}

extension MercadoPago.Path.V1.Order.Transactions {
    public func create(
        payments: [MercadoPago.OrderPayment],
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V1.Orders.Transactions.Reply.Create {
        try await self.contract.v1.orders.transactions.create(
            orderId: self.orderId,
            MercadoPagoContracts.API.V1.Orders.Transactions.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.Orders.Transactions.Request.Create(payments: payments)
        )
    }
}
