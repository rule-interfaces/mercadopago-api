public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
public import JSON_Decimal
public import Mercado_Pago_Types

extension MercadoPago.Path.Checkout {
    public struct Preferences: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Checkout {
    public var preferences: MercadoPago.Path.Checkout.Preferences { .init(contract: contract) }
}

extension MercadoPago.Path.Checkout.Preferences {
    public func create(
        items: [MercadoPago.PreferenceItem],
        payer: MercadoPago.PreferencePayer? = nil,
        paymentMethods: MercadoPago.PreferencePaymentMethods? = nil,
        shipments: MercadoPago.PreferenceShipments? = nil,
        backUrls: MercadoPago.PreferenceBackUrls? = nil,
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statementDescriptor: String? = nil,
        additionalInfo: String? = nil,
        autoReturn: MercadoPagoContracts.API.Checkout.Preferences.Request.Create.AutoReturn? = nil,
        externalReference: String? = nil,
        expires: Bool? = nil,
        expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        marketplace: String? = nil,
        marketplaceFee: JSON.Decimal? = nil,
        differentialPricing: MercadoPagoContracts.API.Checkout.Preferences.Request.Create.DifferentialPricing? = nil,
        binaryMode: Bool? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Preference {
        try await self.contract.checkout.preferences.create(
            MercadoPagoContracts.API.Checkout.Preferences.Request.Create(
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
        ).body
    }

    public func createReply(
        items: [MercadoPago.PreferenceItem],
        payer: MercadoPago.PreferencePayer? = nil,
        paymentMethods: MercadoPago.PreferencePaymentMethods? = nil,
        shipments: MercadoPago.PreferenceShipments? = nil,
        backUrls: MercadoPago.PreferenceBackUrls? = nil,
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statementDescriptor: String? = nil,
        additionalInfo: String? = nil,
        autoReturn: MercadoPagoContracts.API.Checkout.Preferences.Request.Create.AutoReturn? = nil,
        externalReference: String? = nil,
        expires: Bool? = nil,
        expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        marketplace: String? = nil,
        marketplaceFee: JSON.Decimal? = nil,
        differentialPricing: MercadoPagoContracts.API.Checkout.Preferences.Request.Create.DifferentialPricing? = nil,
        binaryMode: Bool? = nil
    ) async throws(MercadoPago.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MercadoPago.Preference> {
        try await self.contract.checkout.preferences.create(
            MercadoPagoContracts.API.Checkout.Preferences.Request.Create(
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
