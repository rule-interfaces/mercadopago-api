public import Mercado_Pago_Types

extension MercadoPago.Path.Terminals.V1 {
    public struct Actions: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Terminals.V1 {
    public var actions: MercadoPago.Path.Terminals.V1.Actions { .init(contract: contract) }
}

extension MercadoPago.Path.Terminals.V1.Actions {
    public func create(
        type: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.TypeValue,
        externalReference: String,
        config: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.Config,
        content: MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create.Content
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Create {
        try await self.contract.terminals.v1.actions.create(
            MercadoPagoContracts.API.Terminals.V1.Actions.Request.Create(type: type, externalReference: externalReference, config: config, content: content)
        )
    }
}
