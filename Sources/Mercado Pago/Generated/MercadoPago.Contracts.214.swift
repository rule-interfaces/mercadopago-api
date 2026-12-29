public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Orders.Qr.Seller {
    public struct User: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
    }
}

extension MercadoPago.Path.Instore.Orders.Qr.Seller {
    public func user(_ userId: Int64) -> MercadoPago.Path.Instore.Orders.Qr.Seller.User { .init(contract: contract, userId: userId) }
}
