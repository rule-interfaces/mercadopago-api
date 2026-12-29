public import Coder
public import IETF_RFC_3339
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Payments {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Payments {
    public var search: MercadoPago.Path.V1.Payments.Search { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Payments.Search {
    public func list(
        sort: String,
        criteria: MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.Criteria,
        externalReference: String? = nil,
        range: MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.Range? = nil,
        beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: String? = nil,
        storeId: String? = nil,
        posId: String? = nil,
        collectorId: String? = nil,
        payerId: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.PaymentSearchResult {
        try await self.contract.v1.payments.search.list(
            MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery(
                sort: sort,
                criteria: criteria,
                externalReference: externalReference,
                range: range,
                beginDate: beginDate,
                endDate: endDate,
                status: status,
                storeId: storeId,
                posId: posId,
                collectorId: collectorId,
                payerId: payerId,
                limit: limit,
                offset: offset
            )
        )
    }
}
