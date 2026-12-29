public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore {
    public struct Pos: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let externalStoreId: String
    }
}

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore {
    public var pos: MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore.Pos { .init(contract: contract, userId: userId, externalStoreId: externalStoreId) }
}
