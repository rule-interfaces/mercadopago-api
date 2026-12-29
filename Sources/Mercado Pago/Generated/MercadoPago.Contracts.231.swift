public import Mercado_Pago_Types

extension MercadoPago.Path.Mpmobile.Instore {
    public struct Qr: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Mpmobile.Instore {
    public var qr: MercadoPago.Path.Mpmobile.Instore.Qr { .init(contract: contract) }
}
