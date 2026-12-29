public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr {
    public struct Seller: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Instore.Qr {
    public var seller: MercadoPago.Path.Instore.Qr.Seller { .init(contract: contract) }
}
