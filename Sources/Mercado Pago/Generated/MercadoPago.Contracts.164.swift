public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Payout.Transaction {
    public struct Cancel: Sendable {
        package let contract: MercadoPagoContracts.API
        package let payoutId: String
        package let transactionId: String
    }
}

extension MercadoPago.Path.V1.Payout.Transaction {
    public var cancel: MercadoPago.Path.V1.Payout.Transaction.Cancel { .init(contract: contract, payoutId: payoutId, transactionId: transactionId) }
}

extension MercadoPago.Path.V1.Payout.Transaction.Cancel {
    public func create() async throws(MercadoPago.Failure) { try await self.contract.v1.payouts.transactions.cancel.create(payoutId: self.payoutId, transactionId: self.transactionId) }
}
