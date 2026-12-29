public import Mercado_Pago_Types

extension MercadoPago.Path.Mpmobile {
    public struct Instore: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Mpmobile {
    public var instore: MercadoPago.Path.Mpmobile.Instore { .init(contract: contract) }
}
