public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Payouts: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var payouts: MercadoPago.Path.V1.Payouts { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Payouts {
    public func create(_ headers: MercadoPagoContracts.API.V1.Payouts.Request.CreateHeaders, _ request: MercadoPagoContracts.API.V1.Payouts.Request.Create) async throws(MercadoPago.Failure) -> JSON {
        try await self.contract.v1.payouts.create(headers, request)
    }
}
