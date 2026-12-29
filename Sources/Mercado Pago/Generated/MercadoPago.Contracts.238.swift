public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claims {
    public struct Reason: Sendable {
        package let contract: MercadoPagoContracts.API
        package let reasonId: String
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claims {
    public func reason(_ reasonId: String) -> MercadoPago.Path.PostPurchase.V1.Claims.Reason { .init(contract: contract, reasonId: reasonId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claims.Reason {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.ClaimReason { try await self.contract.postPurchase.v1.claims.reasons.get(reasonId: self.reasonId) }
}
