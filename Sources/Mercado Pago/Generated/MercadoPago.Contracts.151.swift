public import Coder
public import IETF_RFC_9562
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Order: Sendable {
        package let contract: MercadoPagoContracts.API
        package let orderId: String
    }
}

extension MercadoPago.Path.V1 {
    public func order(_ orderId: String) -> MercadoPago.Path.V1.Order { .init(contract: contract, orderId: orderId) }
}

extension MercadoPago.Path.V1.Order {
    public func cancel(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(MercadoPago.Failure) -> MercadoPago.Order {
        try await self.contract.v1.orders.cancel(orderId: self.orderId, MercadoPagoContracts.API.V1.Orders.Request.CancelHeaders(xIdempotencyKey: xIdempotencyKey))
    }

    public func process(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(MercadoPago.Failure) -> MercadoPago.Order {
        try await self.contract.v1.orders.process(orderId: self.orderId, MercadoPagoContracts.API.V1.Orders.Request.ProcessHeaders(xIdempotencyKey: xIdempotencyKey))
    }

    public func capture(xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V1.Orders.Reply.Capture {
        try await self.contract.v1.orders.capture(orderId: self.orderId, MercadoPagoContracts.API.V1.Orders.Request.CaptureHeaders(xIdempotencyKey: xIdempotencyKey))
    }

    public func refund(
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        transactions: [MercadoPagoContracts.API.V1.Orders.Request.Refund.Transactions]? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V1.Orders.Reply.Refund {
        try await self.contract.v1.orders.refund(
            orderId: self.orderId,
            MercadoPagoContracts.API.V1.Orders.Request.RefundHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.Orders.Request.Refund(transactions: transactions)
        )
    }

    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Order { try await self.contract.v1.orders.get(orderId: self.orderId) }
}
