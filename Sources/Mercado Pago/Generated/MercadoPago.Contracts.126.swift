public import Coder
public import IETF_RFC_9562
public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Payouts: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var payouts: MercadoPago.Path.V1.Payouts { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Payouts {
    public func create(
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        externalReference: String? = nil,
        transactions: [MercadoPagoContracts.API.V1.Payouts.Request.Create.Transactions]? = nil
    ) async throws(MercadoPago.Failure) -> JSON {
        try await self.contract.v1.payouts.create(
            MercadoPagoContracts.API.V1.Payouts.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.Payouts.Request.Create(externalReference: externalReference, transactions: transactions)
        )
    }
}
