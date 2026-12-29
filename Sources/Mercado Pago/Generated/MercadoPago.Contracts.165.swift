public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct TransactionIntent: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path.V1 {
    public func transactionIntent(_ id: String) -> MercadoPago.Path.V1.TransactionIntent { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.V1.TransactionIntent {
    public func get() async throws(MercadoPago.Failure) -> JSON { try await self.contract.v1.transactionIntents.get(id: self.id) }
}
