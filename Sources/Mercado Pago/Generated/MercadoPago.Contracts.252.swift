public import Coder
public import IETF_RFC_3986
public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Subscription: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path {
    public func subscription(_ id: String) -> MercadoPago.Path.Subscription { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.Subscription {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Subscription { try await self.contract.preapproval.get(id: self.id) }

    public func update(
        reason: String? = nil,
        externalReference: String? = nil,
        backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        autoRecurring: MercadoPago.AutoRecurring? = nil,
        cardTokenId: String? = nil,
        cardTokenIdSecondary: String? = nil,
        paymentMethodIdSecondary: String? = nil,
        status: MercadoPagoContracts.API.Preapproval.Request.Update.Status? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Subscription {
        try await self.contract.preapproval.update(
            id: self.id,
            MercadoPagoContracts.API.Preapproval.Request.Update(
                reason: reason,
                externalReference: externalReference,
                backUrl: backUrl,
                autoRecurring: autoRecurring,
                cardTokenId: cardTokenId,
                cardTokenIdSecondary: cardTokenIdSecondary,
                paymentMethodIdSecondary: paymentMethodIdSecondary,
                status: status
            )
        )
    }
}
