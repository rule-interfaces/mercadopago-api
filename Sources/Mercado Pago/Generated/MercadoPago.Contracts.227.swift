public import Mercado_Pago_Types

extension MercadoPago.Path.Terminals.V1 {
    public struct Action: Sendable {
        package let contract: MercadoPagoContracts.API
        package let actionId: String
    }
}

extension MercadoPago.Path.Terminals.V1 {
    public func action(_ actionId: String) -> MercadoPago.Path.Terminals.V1.Action { .init(contract: contract, actionId: actionId) }
}

extension MercadoPago.Path.Terminals.V1.Action {
    public func get() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Terminals.V1.Actions.Reply.Get { try await self.contract.terminals.v1.actions.get(actionId: self.actionId) }

    public func cancel() async throws(MercadoPago.Failure) { try await self.contract.terminals.v1.actions.cancel(actionId: self.actionId) }
}
