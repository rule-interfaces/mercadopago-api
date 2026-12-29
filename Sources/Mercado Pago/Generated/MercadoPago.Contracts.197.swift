public import Mercado_Pago_Types

extension MercadoPago.Path.Instore {
    public struct Qr: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Instore {
    public var qr: MercadoPago.Path.Instore.Qr { .init(contract: contract) }
}
