public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public struct Evidences: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public var evidences: MercadoPago.Path.PostPurchase.V1.Claim.Evidences { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Evidences {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPago.ClaimEvidence] { try await self.contract.postPurchase.v1.claims.evidences.list(claimId: self.claimId) }
}
