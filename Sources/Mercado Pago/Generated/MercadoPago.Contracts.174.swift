public import Coder
public import IETF_RFC_3986
public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct MerchantOrders: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var merchantOrders: MercadoPago.Path.MerchantOrders { .init(contract: contract) }
}

extension MercadoPago.Path.MerchantOrders {
    public func create(
        externalReference: String? = nil,
        preferenceId: String? = nil,
        marketplace: String? = nil,
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        sponsorId: Int64? = nil,
        payer: MercadoPagoContracts.API.MerchantOrders.Request.Create.Payer? = nil,
        siteId: MercadoPagoContracts.API.MerchantOrders.Request.Create.SiteId? = nil,
        items: [JSON]? = nil,
        additionalInfo: String? = nil,
        applicationId: String? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.MerchantOrder {
        try await self.contract.merchantOrders.create(
            MercadoPagoContracts.API.MerchantOrders.Request.Create(
                externalReference: externalReference,
                preferenceId: preferenceId,
                marketplace: marketplace,
                notificationUrl: notificationUrl,
                sponsorId: sponsorId,
                payer: payer,
                siteId: siteId,
                items: items,
                additionalInfo: additionalInfo,
                applicationId: applicationId
            )
        )
    }
}
