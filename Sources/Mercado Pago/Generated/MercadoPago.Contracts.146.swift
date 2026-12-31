public import Coder
public import IETF_RFC_9562
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct AdvancedPayments: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var advancedPayments: MercadoPago.Path.V1.AdvancedPayments { .init(contract: contract) }
}

extension MercadoPago.Path.V1.AdvancedPayments {
    public func create(
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        walletPayment: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create.WalletPayment? = nil,
        payer: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create.Payer? = nil,
        binaryMode: Bool? = nil,
        capture: Bool? = nil,
        xMeliSessionId: String? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.AdvancedPayment {
        try await self.contract.v1.advancedPayments.create(
            MercadoPagoContracts.API.V1.AdvancedPayments.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey, xMeliSessionId: xMeliSessionId),
            MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create(walletPayment: walletPayment, payer: payer, binaryMode: binaryMode, capture: capture)
        )
    }
}
