public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Orders.Qr.Seller.User {
    public struct Pos: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
    }
}

extension MercadoPago.Path.Instore.Orders.Qr.Seller.User {
    public var pos: MercadoPago.Path.Instore.Orders.Qr.Seller.User.Pos { .init(contract: contract, userId: userId) }
}
