public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
public import JSON_Decimal
public import Mercado_Pago_Types

extension MercadoPago.Path.Checkout {
    public struct Preference: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path.Checkout {
    public func preference(_ id: String) -> MercadoPago.Path.Checkout.Preference { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.Checkout.Preference {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Preference { try await self.contract.checkout.preferences.get(id: self.id) }

    public func update(
        items: [MercadoPago.PreferenceItem],
        payer: MercadoPago.PreferencePayer? = nil,
        paymentMethods: MercadoPago.PreferencePaymentMethods? = nil,
        shipments: MercadoPago.PreferenceShipments? = nil,
        backUrls: MercadoPago.PreferenceBackUrls? = nil,
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statementDescriptor: String? = nil,
        additionalInfo: String? = nil,
        autoReturn: MercadoPagoContracts.API.Checkout.Preferences.Request.Update.AutoReturn? = nil,
        externalReference: String? = nil,
        expires: Bool? = nil,
        expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        marketplace: String? = nil,
        marketplaceFee: JSON.Decimal? = nil,
        differentialPricing: MercadoPagoContracts.API.Checkout.Preferences.Request.Update.DifferentialPricing? = nil,
        binaryMode: Bool? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Preference {
        try await self.contract.checkout.preferences.update(
            id: self.id,
            MercadoPagoContracts.API.Checkout.Preferences.Request.Update(
                items: items,
                payer: payer,
                paymentMethods: paymentMethods,
                shipments: shipments,
                backUrls: backUrls,
                notificationUrl: notificationUrl,
                statementDescriptor: statementDescriptor,
                additionalInfo: additionalInfo,
                autoReturn: autoReturn,
                externalReference: externalReference,
                expires: expires,
                expirationDateFrom: expirationDateFrom,
                expirationDateTo: expirationDateTo,
                marketplace: marketplace,
                marketplaceFee: marketplaceFee,
                differentialPricing: differentialPricing,
                binaryMode: binaryMode
            )
        )
    }
}
