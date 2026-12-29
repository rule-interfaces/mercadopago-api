public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Terminals: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var terminals: MercadoPago.Path.Terminals { .init(contract: contract) }
}
