public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions {
    public struct OpenDispute: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions {
    public var openDispute: MercadoPago.Path.PostPurchase.V1.Claim.Actions.OpenDispute { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions.OpenDispute {
    public func create() async throws(MercadoPago.Failure) { try await self.contract.postPurchase.v1.claims.actions.openDispute.create(claimId: self.claimId) }
}
