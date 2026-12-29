public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Checkout: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var checkout: MercadoPago.Path.Checkout { .init(contract: contract) }
}
