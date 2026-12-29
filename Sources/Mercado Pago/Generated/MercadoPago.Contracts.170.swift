public import Coder
public import Decimal
public import Email
public import Mercado_Pago_Types

extension MercadoPago.Path.Preapproval {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Preapproval {
    public var search: MercadoPago.Path.Preapproval.Search { .init(contract: contract) }
}

extension MercadoPago.Path.Preapproval.Search {
    public func list(
        q: String? = nil,
        payerId: Int64? = nil,
        payerEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        preapprovalPlanId: String? = nil,
        transactionAmount: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        semaphore: String? = nil,
        status: MercadoPagoContracts.API.Preapproval.Search.Request.ListQuery.Status? = nil,
        sort: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionSearchResult {
        try await self.contract.preapproval.search.list(
            MercadoPagoContracts.API.Preapproval.Search.Request.ListQuery(
                q: q,
                payerId: payerId,
                payerEmail: payerEmail,
                preapprovalPlanId: preapprovalPlanId,
                transactionAmount: transactionAmount,
                semaphore: semaphore,
                status: status,
                sort: sort,
                limit: limit,
                offset: offset
            )
        )
    }
}
