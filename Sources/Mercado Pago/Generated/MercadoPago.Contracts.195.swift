public import Mercado_Pago_Types

extension MercadoPago.Path.Point.IntegrationApi {
    public struct RefundIntent: Sendable {
        package let contract: MercadoPagoContracts.API
        package let refundintentid: String
    }
}

extension MercadoPago.Path.Point.IntegrationApi {
    public func refundIntent(_ refundintentid: String) -> MercadoPago.Path.Point.IntegrationApi.RefundIntent { .init(contract: contract, refundintentid: refundintentid) }
}

extension MercadoPago.Path.Point.IntegrationApi.RefundIntent {
    public func get() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Point.IntegrationApi.Refund.Reply.Get {
        try await self.contract.point.integrationApi.refund.get(refundintentid: self.refundintentid)
    }
}
