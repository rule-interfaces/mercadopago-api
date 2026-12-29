public import Mercado_Pago_Types

extension MercadoPago.Path.Terminals.V1 {
    public struct Setup: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Terminals.V1 {
    public var setup: MercadoPago.Path.Terminals.V1.Setup { .init(contract: contract) }
}

extension MercadoPago.Path.Terminals.V1.Setup {
    public func update(terminals: [MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update.Terminals]) async throws(MercadoPago.Failure) {
        try await self.contract.terminals.v1.setup.update(MercadoPagoContracts.API.Terminals.V1.Setup.Request.Update(terminals: terminals))
    }
}
