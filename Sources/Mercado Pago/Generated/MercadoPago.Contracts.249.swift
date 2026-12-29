public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public struct Attachment: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
        package let fileName: String
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public func attachment(_ fileName: String) -> MercadoPago.Path.PostPurchase.V1.Claim.Attachment { .init(contract: contract, claimId: claimId, fileName: fileName) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Attachment {
    public func get() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Reply.Get {
        try await self.contract.postPurchase.v1.claims.attachments.get(claimId: self.claimId, fileName: self.fileName)
    }
}
