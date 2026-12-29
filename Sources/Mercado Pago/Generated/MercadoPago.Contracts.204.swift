public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalPos {
    public struct Orders: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let externalPosId: String
    }
}

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalPos {
    public var orders: MercadoPago.Path.Instore.Qr.Seller.User.ExternalPos.Orders { .init(contract: contract, userId: userId, externalPosId: externalPosId) }
}

extension MercadoPago.Path.Instore.Qr.Seller.User.ExternalPos.Orders {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(MercadoPago.Failure) -> JSON { try await self.contract.instore.qr.seller.collectors.pos.orders.get(userId: self.userId, externalPosId: self.externalPosId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(MercadoPago.Failure) { try await self.contract.instore.qr.seller.collectors.pos.orders.delete(userId: self.userId, externalPosId: self.externalPosId) }
}
