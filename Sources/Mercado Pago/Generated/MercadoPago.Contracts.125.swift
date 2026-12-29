public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct IdentificationTypes: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var identificationTypes: MercadoPago.Path.V1.IdentificationTypes { .init(contract: contract) }
}

extension MercadoPago.Path.V1.IdentificationTypes {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPagoContracts.API.V1.IdentificationTypes.Reply.List] { try await self.contract.v1.identificationTypes.list() }
}
