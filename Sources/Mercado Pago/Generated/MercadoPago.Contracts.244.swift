public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions {
    public struct SendMessage: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions {
    public var sendMessage: MercadoPago.Path.PostPurchase.V1.Claim.Actions.SendMessage { .init(contract: contract, claimId: claimId) }
}

extension MercadoPago.Path.PostPurchase.V1.Claim.Actions.SendMessage {
    public func create(message: String, applicationId: String? = nil, attachments: [String]? = nil) async throws(MercadoPago.Failure) {
        try await self.contract.postPurchase.v1.claims.actions.sendMessage.create(
            claimId: self.claimId,
            MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request.CreateQuery(applicationId: applicationId),
            MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request.Create(message: message, attachments: attachments)
        )
    }
}
