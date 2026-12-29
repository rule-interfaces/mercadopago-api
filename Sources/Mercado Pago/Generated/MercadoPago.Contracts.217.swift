public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Orders.Qr.Seller.User.ExternalPos {
    public struct Qrs: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let externalPosId: String
    }
}

extension MercadoPago.Path.Instore.Orders.Qr.Seller.User.ExternalPos {
    public var qrs: MercadoPago.Path.Instore.Orders.Qr.Seller.User.ExternalPos.Qrs { .init(contract: contract, userId: userId, externalPosId: externalPosId) }
}

extension MercadoPago.Path.Instore.Orders.Qr.Seller.User.ExternalPos.Qrs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ request: JSON) async throws(MercadoPago.Failure) {
        try await self.contract.instore.orders.qr.seller.collectors.pos.qrs.create(userId: self.userId, externalPosId: self.externalPosId, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createDynamic(_ request: JSON) async throws(MercadoPago.Failure) {
        try await self.contract.instore.orders.qr.seller.collectors.pos.qrs.createDynamic(userId: self.userId, externalPosId: self.externalPosId, request)
    }
}
