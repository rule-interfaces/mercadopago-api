public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public struct Messages: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public var messages: MercadoPago.Path.PostPurchase.V1.Claim.Messages { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Messages {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPago.ClaimMessage] { try await self.contract.postPurchase.v1.claims.messages.list(claimId: self.claimId) }
}
