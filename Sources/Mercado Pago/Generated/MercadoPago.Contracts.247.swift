public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public struct Attachments: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public var attachments: MercadoPago.Path.PostPurchase.V1.Claim.Attachments { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Attachments {
    public func create(file: HTTP.Body.Multipart.File) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Reply.Create {
        try await self.contract.postPurchase.v1.claims.attachments.create(claimId: self.claimId, MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Request.Create(file: file))
    }
}
