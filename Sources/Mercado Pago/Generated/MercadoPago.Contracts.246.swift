public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions {
    public struct Evidences: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions {
    public var evidences: MercadoPago.Path.PostPurchase.V1.Claim.Actions.Evidences { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions.Evidences {
    public func create(type: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request.Create.TypeValue? = nil, value: String? = nil) async throws(MercadoPago.Failure) {
        try await self.contract.postPurchase.v1.claims.actions.evidences.create(
            claimId: self.claimId,
            MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Request.Create(type: type, value: value)
        )
    }
}
