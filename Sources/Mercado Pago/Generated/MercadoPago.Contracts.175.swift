public import Coder
public import IETF_RFC_3339
public import Mercado_Pago_Types

extension MercadoPago.Path.MerchantOrders {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.MerchantOrders {
    public var search: MercadoPago.Path.MerchantOrders.Search { .init(contract: contract) }
}

extension MercadoPago.Path.MerchantOrders.Search {
    public func list(
        status: MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.Status? = nil,
        preferenceId: String? = nil,
        applicationId: String? = nil,
        payerId: Int64? = nil,
        sponsorId: Int64? = nil,
        externalReference: String? = nil,
        siteId: MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.SiteId? = nil,
        marketplace: String? = nil,
        dateCreatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.MerchantOrderSearchResult {
        try await self.contract.merchantOrders.search.list(
            MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery(
                status: status,
                preferenceId: preferenceId,
                applicationId: applicationId,
                payerId: payerId,
                sponsorId: sponsorId,
                externalReference: externalReference,
                siteId: siteId,
                marketplace: marketplace,
                dateCreatedFrom: dateCreatedFrom,
                dateCreatedTo: dateCreatedTo,
                lastUpdatedFrom: lastUpdatedFrom,
                lastUpdatedTo: lastUpdatedTo,
                limit: limit,
                offset: offset
            )
        )
    }
}
