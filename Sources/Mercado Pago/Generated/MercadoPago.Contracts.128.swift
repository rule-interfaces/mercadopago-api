public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.TransactionIntents {
    public struct Process: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.TransactionIntents {
    public var process: MercadoPago.Path.V1.TransactionIntents.Process { .init(contract: contract) }
}

extension MercadoPago.Path.V1.TransactionIntents.Process {
    public func create(
        _ headers: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.CreateHeaders,
        _ request: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create
    ) async throws(MercadoPago.Failure) -> JSON {
        try await self.contract.v1.transactionIntents.process.create(headers, request)
    }
}
