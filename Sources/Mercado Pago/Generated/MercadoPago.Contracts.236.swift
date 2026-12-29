public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claims {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claims {
    public var search: MercadoPago.Path.PostPurchase.V1.Claims.Search { .init(contract: contract) }
}

extension MercadoPago.Path.PostPurchase.V1.Claims.Search {
    public func list(
        id: Int64? = nil,
        type: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.TypeValue? = nil,
        stage: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.Stage? = nil,
        status: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.ClaimSearchResult {
        try await self.contract.postPurchase.v1.claims.search.list(
            MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery(id: id, type: type, stage: stage, status: status, limit: limit, offset: offset)
        )
    }
}
