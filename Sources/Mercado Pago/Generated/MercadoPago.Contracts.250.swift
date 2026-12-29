public import Byte
public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim.Attachment {
    public struct Download: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
        package let fileName: String
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Attachment {
    public var download: MercadoPago.Path.PostPurchase.V1.Claim.Attachment.Download { .init(contract: contract, claimId: claimId, fileName: fileName) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Attachment.Download {
    public func get() async throws(MercadoPago.Failure) -> [Byte] { try await self.contract.postPurchase.v1.claims.attachments.download.get(claimId: self.claimId, fileName: self.fileName) }
}
