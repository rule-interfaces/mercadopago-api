public import Coder
public import IETF_RFC_3986
public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct SubscriptionPlan: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path {
    public func subscriptionPlan(_ id: String) -> MercadoPago.Path.SubscriptionPlan { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.SubscriptionPlan {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionPlan { try await self.contract.preapprovalPlan.get(id: self.id) }

    public func update(
        reason: String,
        autoRecurring: MercadoPago.AutoRecurring,
        paymentMethodsAllowed: MercadoPagoContracts.API.PreapprovalPlan.Request.Update.PaymentMethodsAllowed? = nil,
        backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionPlan {
        try await self.contract.preapprovalPlan.update(
            id: self.id,
            MercadoPagoContracts.API.PreapprovalPlan.Request.Update(reason: reason, autoRecurring: autoRecurring, paymentMethodsAllowed: paymentMethodsAllowed, backUrl: backUrl)
        )
    }
}
