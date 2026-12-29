public import Mercado_Pago_Types

extension MercadoPago.Path.PreapprovalPlan {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.PreapprovalPlan {
    public var search: MercadoPago.Path.PreapprovalPlan.Search { .init(contract: contract) }
}

extension MercadoPago.Path.PreapprovalPlan.Search {
    public func list(
        status: MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.Status? = nil,
        q: String? = nil,
        sort: String? = nil,
        criteria: MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.Criteria? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionPlanSearchResult {
        try await self.contract.preapprovalPlan.search.list(
            MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery(status: status, q: q, sort: sort, criteria: criteria, limit: limit, offset: offset)
        )
    }
}
