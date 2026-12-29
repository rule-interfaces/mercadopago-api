public import Coder
public import Email
public import IETF_RFC_3986
public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Preapproval: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var preapproval: MercadoPago.Path.Preapproval { .init(contract: contract) }
}

extension MercadoPago.Path.Preapproval {
    public func create(
        reason: String,
        payerEmail: Coder::Coder.Text<Email::Email.Address>,
        autoRecurring: MercadoPago.AutoRecurring,
        preapprovalPlanId: String? = nil,
        cardTokenId: String? = nil,
        backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        externalReference: String? = nil,
        status: MercadoPagoContracts.API.Preapproval.Request.Create.Status? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Subscription {
        try await self.contract.preapproval.create(
            MercadoPagoContracts.API.Preapproval.Request.Create(
                reason: reason,
                payerEmail: payerEmail,
                autoRecurring: autoRecurring,
                preapprovalPlanId: preapprovalPlanId,
                cardTokenId: cardTokenId,
                backUrl: backUrl,
                externalReference: externalReference,
                status: status
            )
        )
    }
}
