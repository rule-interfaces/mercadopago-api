public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Mpmobile: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var mpmobile: MercadoPago.Path.Mpmobile { .init(contract: contract) }
}
