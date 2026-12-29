public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Payment {
    public struct Cancellations: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: Int64
    }
}

extension MercadoPago.Path.V1.Payment {
    public var cancellations: MercadoPago.Path.V1.Payment.Cancellations { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.V1.Payment.Cancellations {
    public func create() async throws(MercadoPago.Failure) -> MercadoPago.Payment {
        try await self.contract.v1.payments.cancellations.create(id: self.id, MercadoPagoContracts.API.V1.Payments.Cancellations.Request.Create())
    }
}
