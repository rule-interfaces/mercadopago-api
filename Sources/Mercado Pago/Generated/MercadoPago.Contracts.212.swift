public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Orders.Qr {
    public struct Seller: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Instore.Orders.Qr {
    public var seller: MercadoPago.Path.Instore.Orders.Qr.Seller { .init(contract: contract) }
}
