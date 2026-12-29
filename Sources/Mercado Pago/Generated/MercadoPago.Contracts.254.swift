public import Coder
public import IETF_RFC_3986
public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct MerchantOrder: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: Int64
    }
}

extension MercadoPago.Path {
    public func merchantOrder(_ id: Int64) -> MercadoPago.Path.MerchantOrder { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.MerchantOrder {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.MerchantOrder { try await self.contract.merchantOrders.get(id: self.id) }

    public func update(
        externalReference: String? = nil,
        preferenceId: String? = nil,
        marketplace: String? = nil,
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        sponsorId: Int64? = nil,
        payer: MercadoPagoContracts.API.MerchantOrders.Request.Update.Payer? = nil,
        siteId: MercadoPagoContracts.API.MerchantOrders.Request.Update.SiteId? = nil,
        items: [JSON]? = nil,
        additionalInfo: String? = nil,
        applicationId: String? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.MerchantOrder {
        try await self.contract.merchantOrders.update(
            id: self.id,
            MercadoPagoContracts.API.MerchantOrders.Request.Update(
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
