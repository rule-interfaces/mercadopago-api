public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore.ExternalPos {
    public struct Orders: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let externalStoreId: String
        package let externalPosId: String
    }
}

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore.ExternalPos {
    public var orders: MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore.ExternalPos.Orders {
        .init(contract: contract, userId: userId, externalStoreId: externalStoreId, externalPosId: externalPosId)
    }
}

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalStore.ExternalPos.Orders {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ request: JSON) async throws(MercadoPago.Failure) {
        try await self.contract.instore.qr.seller.collectors.stores.pos.orders.create(userId: self.userId, externalStoreId: self.externalStoreId, externalPosId: self.externalPosId, request)
    }
}
