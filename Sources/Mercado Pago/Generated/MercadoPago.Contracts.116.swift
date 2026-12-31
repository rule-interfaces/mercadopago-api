public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
public import JSON_Decimal
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Payments: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var payments: MercadoPago.Path.V1.Payments { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Payments {
    public func create(
        transactionAmount: JSON.Decimal,
        payer: MercadoPago.PaymentPayer,
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        token: String? = nil,
        description: String? = nil,
        installments: Int64? = nil,
        paymentMethodId: String? = nil,
        issuerId: String? = nil,
        capture: Bool? = nil,
        binaryMode: Bool? = nil,
        externalReference: String? = nil,
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statementDescriptor: String? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        metadata: JSON? = nil,
        additionalInfo: MercadoPago.PaymentAdditionalInfo? = nil,
        applicationFee: JSON.Decimal? = nil,
        couponCode: String? = nil,
        couponAmount: JSON.Decimal? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Payment {
        try await self.contract.v1.payments.create(
            MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.Payments.Request.Create(
                transactionAmount: transactionAmount,
                payer: payer,
                token: token,
                description: description,
                installments: installments,
                paymentMethodId: paymentMethodId,
                issuerId: issuerId,
                capture: capture,
                binaryMode: binaryMode,
                externalReference: externalReference,
                notificationUrl: notificationUrl,
                statementDescriptor: statementDescriptor,
                callbackUrl: callbackUrl,
                dateOfExpiration: dateOfExpiration,
                metadata: metadata,
                additionalInfo: additionalInfo,
                applicationFee: applicationFee,
                couponCode: couponCode,
                couponAmount: couponAmount
            )
        ).body
    }

    public func createReply(
        transactionAmount: JSON.Decimal,
        payer: MercadoPago.PaymentPayer,
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        token: String? = nil,
        description: String? = nil,
        installments: Int64? = nil,
        paymentMethodId: String? = nil,
        issuerId: String? = nil,
        capture: Bool? = nil,
        binaryMode: Bool? = nil,
        externalReference: String? = nil,
        notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statementDescriptor: String? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        metadata: JSON? = nil,
        additionalInfo: MercadoPago.PaymentAdditionalInfo? = nil,
        applicationFee: JSON.Decimal? = nil,
        couponCode: String? = nil,
        couponAmount: JSON.Decimal? = nil
    ) async throws(MercadoPago.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MercadoPago.Payment> {
        try await self.contract.v1.payments.create(
            MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.Payments.Request.Create(
                transactionAmount: transactionAmount,
                payer: payer,
                token: token,
                description: description,
                installments: installments,
                paymentMethodId: paymentMethodId,
                issuerId: issuerId,
                capture: capture,
                binaryMode: binaryMode,
                externalReference: externalReference,
                notificationUrl: notificationUrl,
                statementDescriptor: statementDescriptor,
                callbackUrl: callbackUrl,
                dateOfExpiration: dateOfExpiration,
                metadata: metadata,
                additionalInfo: additionalInfo,
                applicationFee: applicationFee,
                couponCode: couponCode,
                couponAmount: couponAmount
            )
        )
    }
}
