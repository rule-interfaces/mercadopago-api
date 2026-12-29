public import Mercado_Pago_Types

extension MercadoPago.Path.Instore {
    public struct Orders: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Instore {
    public var orders: MercadoPago.Path.Instore.Orders { .init(contract: contract) }
}
