public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Orders.Qr.Seller {
    public struct Collectors: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Instore.Orders.Qr.Seller {
    public var collectors: MercadoPago.Path.Instore.Orders.Qr.Seller.Collectors { .init(contract: contract) }
}
