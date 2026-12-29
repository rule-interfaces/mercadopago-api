public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct PaymentMethods: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var paymentMethods: MercadoPago.Path.V1.PaymentMethods { .init(contract: contract) }
}

extension MercadoPago.Path.V1.PaymentMethods {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPagoContracts.API.V1.PaymentMethods.Reply.List] { try await self.contract.v1.paymentMethods.list() }
}
