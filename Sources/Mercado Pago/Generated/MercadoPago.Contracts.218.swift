public import Mercado_Pago_Types

extension MercadoPago.Path.Instore {
    public struct MerchantOrder: Sendable {
        package let contract: MercadoPagoContracts.API
        package let merchantOrderId: String
    }
}

extension MercadoPago.Path.Instore {
    public func merchantOrder(_ merchantOrderId: String) -> MercadoPago.Path.Instore.MerchantOrder { .init(contract: contract, merchantOrderId: merchantOrderId) }
}

extension MercadoPago.Path.Instore.MerchantOrder {
    public func confirmation(status: MercadoPagoContracts.API.Instore.Orders.Request.Confirmation.Status? = nil) async throws(MercadoPago.Failure) {
        try await self.contract.instore.orders.confirmation(merchantOrderId: self.merchantOrderId, MercadoPagoContracts.API.Instore.Orders.Request.Confirmation(status: status))
    }
}
