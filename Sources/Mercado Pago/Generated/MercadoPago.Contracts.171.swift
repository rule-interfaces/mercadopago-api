public import Mercado_Pago_Types

extension MercadoPago.Path.Preapproval {
    public struct Export: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Preapproval {
    public var export: MercadoPago.Path.Preapproval.Export { .init(contract: contract) }
}

extension MercadoPago.Path.Preapproval.Export {
    public func get(
        collectorId: Int64,
        preapprovalPlanId: String? = nil,
        status: MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.Status? = nil,
        sort: MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.Sort? = nil
    ) async throws(MercadoPago.Failure) -> String {
        try await self.contract.preapproval.export.get(
            MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery(collectorId: collectorId, preapprovalPlanId: preapprovalPlanId, status: status, sort: sort)
        )
    }
}
