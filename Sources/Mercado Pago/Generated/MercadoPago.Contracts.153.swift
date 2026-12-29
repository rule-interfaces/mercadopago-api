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
        _ headers: MercadoPagoContracts.API.V1.Orders.Transactions.Request.UpdateHeaders,
        _ request: MercadoPagoContracts.API.V1.Orders.Transactions.Request.Update
    ) async throws(MercadoPago.Failure) -> MercadoPago.OrderTransactionPayment {
        try await self.contract.v1.orders.transactions.update(orderId: self.orderId, transactionId: self.transactionId, headers, request)
    }

    public func delete() async throws(MercadoPago.Failure) { try await self.contract.v1.orders.transactions.delete(orderId: self.orderId, transactionId: self.transactionId) }
}
