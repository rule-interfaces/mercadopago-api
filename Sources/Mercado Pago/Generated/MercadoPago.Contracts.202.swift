public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr.Seller.User {
    public struct Stores: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
    }
}

extension MercadoPago.Path.Instore.Qr.Seller.User {
    public var stores: MercadoPago.Path.Instore.Qr.Seller.User.Stores { .init(contract: contract, userId: userId) }
}
