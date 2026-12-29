public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct AdvancedPayments: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var advancedPayments: MercadoPago.Path.V1.AdvancedPayments { .init(contract: contract) }
}

extension MercadoPago.Path.V1.AdvancedPayments {
    public func create(
        _ headers: MercadoPagoContracts.API.V1.AdvancedPayments.Request.CreateHeaders,
        _ request: MercadoPagoContracts.API.V1.AdvancedPayments.Request.Create
    ) async throws(MercadoPago.Failure) -> MercadoPago.AdvancedPayment {
        try await self.contract.v1.advancedPayments.create(headers, request)
    }
}
