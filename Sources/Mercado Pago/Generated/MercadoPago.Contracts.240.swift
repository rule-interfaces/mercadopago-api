public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public struct StatusHistory: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public var statusHistory: MercadoPago.Path.PostPurchase.V1.Claim.StatusHistory { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.StatusHistory {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPago.ClaimHistoryEntry] { try await self.contract.postPurchase.v1.claims.statusHistory.list(claimId: self.claimId) }
}
