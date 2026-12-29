public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct TransactionIntents: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var transactionIntents: MercadoPago.Path.V1.TransactionIntents { .init(contract: contract) }
}
