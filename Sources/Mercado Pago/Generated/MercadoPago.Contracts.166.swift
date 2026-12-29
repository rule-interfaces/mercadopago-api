public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct AdvancedPayment: Sendable {
        package let contract: MercadoPagoContracts.API
        package let advancedPaymentId: Int64
    }
}

extension MercadoPago.Path.V1 {
    public func advancedPayment(_ advancedPaymentId: Int64) -> MercadoPago.Path.V1.AdvancedPayment { .init(contract: contract, advancedPaymentId: advancedPaymentId) }
}

extension MercadoPago.Path.V1.AdvancedPayment {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.AdvancedPayment { try await self.contract.v1.advancedPayments.get(advancedPaymentId: self.advancedPaymentId) }

    public func update(
        capture: Bool? = nil,
        status: String? = nil,
        walletPayment: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Update.WalletPayment? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.AdvancedPayment {
        try await self.contract.v1.advancedPayments.update(
            advancedPaymentId: self.advancedPaymentId,
            MercadoPagoContracts.API.V1.AdvancedPayments.Request.Update(capture: capture, status: status, walletPayment: walletPayment)
        )
    }
}
