public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Account: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var account: MercadoPago.Path.V1.Account { .init(contract: contract) }
}
