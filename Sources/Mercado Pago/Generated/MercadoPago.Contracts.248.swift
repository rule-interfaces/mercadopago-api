public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public struct ExpectedResolutions: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public var expectedResolutions: MercadoPago.Path.PostPurchase.V1.Claim.ExpectedResolutions { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.ExpectedResolutions {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPago.MediationResolution] { try await self.contract.postPurchase.v1.claims.expectedResolutions.list(claimId: self.claimId) }
}
