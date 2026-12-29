public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Payout {
    public struct Transaction: Sendable {
        package let contract: MercadoPagoContracts.API
        package let payoutId: String
        package let transactionId: String
    }
}

extension MercadoPago.Path.V1.Payout {
    public func transaction(_ transactionId: String) -> MercadoPago.Path.V1.Payout.Transaction { .init(contract: contract, payoutId: payoutId, transactionId: transactionId) }
}
