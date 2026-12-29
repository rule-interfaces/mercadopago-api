public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Payout {
    public struct Transactions: Sendable {
        package let contract: MercadoPagoContracts.API
        package let payoutId: String
    }
}

extension MercadoPago.Path.V1.Payout {
    public var transactions: MercadoPago.Path.V1.Payout.Transactions { .init(contract: contract, payoutId: payoutId) }
}

extension MercadoPago.Path.V1.Payout.Transactions {
    public func list() async throws(MercadoPago.Failure) -> JSON { try await self.contract.v1.payouts.transactions.list(payoutId: self.payoutId) }
}
