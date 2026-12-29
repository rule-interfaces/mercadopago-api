public import Mercado_Pago_Types

extension MercadoPago.Path.Checkout.Preferences {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Checkout.Preferences {
    public var search: MercadoPago.Path.Checkout.Preferences.Search { .init(contract: contract) }
}

extension MercadoPago.Path.Checkout.Preferences.Search {
    public func list(
        externalReference: String? = nil,
        marketplace: String? = nil,
        siteId: String? = nil,
        sponsorId: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Checkout.Preferences.Search.Reply.List {
        try await self.contract.checkout.preferences.search.list(
            MercadoPagoContracts.API.Checkout.Preferences.Search.Request.ListQuery(
                externalReference: externalReference,
                marketplace: marketplace,
                siteId: siteId,
                sponsorId: sponsorId,
                limit: limit,
                offset: offset
            )
        )
    }
}
