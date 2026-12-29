public import Mercado_Pago_Types

extension MercadoPago.Path.Terminals.V1 {
    public struct List: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Terminals.V1 {
    public var list: MercadoPago.Path.Terminals.V1.List { .init(contract: contract) }
}

extension MercadoPago.Path.Terminals.V1.List {
    public func get() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Terminals.V1.List.Reply.Get { try await self.contract.terminals.v1.list.get() }
}
