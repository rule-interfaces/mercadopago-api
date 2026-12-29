public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr.Seller.User {
    public struct ExternalPos: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
        package let externalPosId: String
    }
}

extension MercadoPago.Path.Instore.Qr.Seller.User {
    public func externalPos(_ externalPosId: String) -> MercadoPago.Path.Instore.Qr.Seller.User.ExternalPos { .init(contract: contract, userId: userId, externalPosId: externalPosId) }
}
