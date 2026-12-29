public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore {
    public struct ExternalPos: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let externalStoreId: String
        package let externalPosId: String
    }
}

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore {
    public func externalPos(_ externalPosId: String) -> MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore.ExternalPos {
        .init(contract: contract, userId: userId, externalStoreId: externalStoreId, externalPosId: externalPosId)
    }
}
