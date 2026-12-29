public import Coder
public import Decimal
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.PaymentMethods {
    public struct Installments: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.PaymentMethods {
    public var installments: MercadoPago.Path.V1.PaymentMethods.Installments { .init(contract: contract) }
}

extension MercadoPago.Path.V1.PaymentMethods.Installments {
    public func list(
        paymentMethodId: String,
        amount: Coder::Coder.Text<Decimal::Decimal.Format128>,
        issuerId: String? = nil,
        bin: String? = nil
    ) async throws(MercadoPago.Failure) -> [MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply.List] {
        try await self.contract.v1.paymentMethods.installments.list(
            MercadoPagoContracts.API.V1.PaymentMethods.Installments.Request.ListQuery(paymentMethodId: paymentMethodId, amount: amount, issuerId: issuerId, bin: bin)
        )
    }
}
