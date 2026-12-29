public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr.Seller.User {
    public struct ExternalStore: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let externalStoreId: String
    }
}

extension MercadoPago.Path.Instore.Qr.Seller.User {
    public func externalStore(_ externalStoreId: String) -> MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore { .init(contract: contract, userId: userId, externalStoreId: externalStoreId) }
}
