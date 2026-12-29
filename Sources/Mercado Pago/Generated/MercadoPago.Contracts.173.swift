public import Mercado_Pago_Types

extension MercadoPago.Path.AuthorizedPayments {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.AuthorizedPayments {
    public var search: MercadoPago.Path.AuthorizedPayments.Search { .init(contract: contract) }
}

extension MercadoPago.Path.AuthorizedPayments.Search {
    public func list(
        preapprovalId: String? = nil,
        paymentId: Int64? = nil,
        payerId: Int64? = nil,
        status: MercadoPagoContracts.API.AuthorizedPayments.Search.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.AuthorizedPaymentSearchResult {
        try await self.contract.authorizedPayments.search.list(
            MercadoPagoContracts.API.AuthorizedPayments.Search.Request.ListQuery(preapprovalId: preapprovalId, paymentId: paymentId, payerId: payerId, status: status, limit: limit, offset: offset)
        )
    }
}
