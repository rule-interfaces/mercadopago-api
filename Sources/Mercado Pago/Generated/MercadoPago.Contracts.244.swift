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
    public func create(
        _ query: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request.CreateQuery,
        _ request: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Request.Create
    ) async throws(MercadoPago.Failure) {
        try await self.contract.postPurchase.v1.claims.actions.sendMessage.create(claimId: self.claimId, query, request)
    }
}
