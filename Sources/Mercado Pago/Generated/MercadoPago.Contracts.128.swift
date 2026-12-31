public import Coder
public import IETF_RFC_9562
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
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        externalReference: String? = nil,
        pointOfInteraction: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create.PointOfInteraction? = nil,
        transaction: MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create.Transaction? = nil
    ) async throws(MercadoPago.Failure) -> JSON {
        try await self.contract.v1.transactionIntents.process.create(
            MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.TransactionIntents.Process.Request.Create(externalReference: externalReference, pointOfInteraction: pointOfInteraction, transaction: transaction)
        )
    }
}
