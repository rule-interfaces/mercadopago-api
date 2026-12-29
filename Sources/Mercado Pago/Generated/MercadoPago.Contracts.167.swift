public import Coder
public import IETF_RFC_3986
public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct PreapprovalPlan: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var preapprovalPlan: MercadoPago.Path.PreapprovalPlan { .init(contract: contract) }
}

extension MercadoPago.Path.PreapprovalPlan {
    public func create(
        reason: String,
        autoRecurring: MercadoPago.AutoRecurring,
        paymentMethodsAllowed: MercadoPagoContracts.API.PreapprovalPlan.Request.Create.PaymentMethodsAllowed? = nil,
        backUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionPlan {
        try await self.contract.preapprovalPlan.create(
            MercadoPagoContracts.API.PreapprovalPlan.Request.Create(reason: reason, autoRecurring: autoRecurring, paymentMethodsAllowed: paymentMethodsAllowed, backUrl: backUrl)
        )
    }
}
