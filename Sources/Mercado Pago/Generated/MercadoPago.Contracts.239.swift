public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1 {
    public struct Claim: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1 {
    public func claim(_ claimId: Int64) -> MercadoPago.Path.PostPurchase.V1.Claim { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Claim { try await self.contract.postPurchase.v1.claims.get(claimId: self.claimId) }
}
