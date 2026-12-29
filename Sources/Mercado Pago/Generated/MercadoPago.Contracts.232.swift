public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.Mpmobile.Instore {
    public struct External: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let externalId: String
    }
}

extension MercadoPago.Path.Mpmobile.Instore {
    public func external(_ userId: Int64, _ externalId: String) -> MercadoPago.Path.Mpmobile.Instore.External { .init(contract: contract, userId: userId, externalId: externalId) }
}

extension MercadoPago.Path.Mpmobile.Instore.External {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ request: JSON) async throws(MercadoPago.Failure) { try await self.contract.mpmobile.instore.qr.create(userId: self.userId, externalId: self.externalId, request) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(MercadoPago.Failure) { try await self.contract.mpmobile.instore.qr.delete(userId: self.userId, externalId: self.externalId) }
}
