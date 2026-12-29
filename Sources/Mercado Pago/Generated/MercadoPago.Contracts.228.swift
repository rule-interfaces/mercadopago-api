public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Stores: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var stores: MercadoPago.Path.Stores { .init(contract: contract) }
}
