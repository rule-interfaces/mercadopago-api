public import Mercado_Pago_Types

extension MercadoPago.Path.Terminals {
    public struct V1: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Terminals {
    public var v1: MercadoPago.Path.Terminals.V1 { .init(contract: contract) }
}
