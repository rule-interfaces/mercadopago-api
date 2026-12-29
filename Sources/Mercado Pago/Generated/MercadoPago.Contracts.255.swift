public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct User: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
    }
}

extension MercadoPago.Path {
    public func user(_ userId: Int64) -> MercadoPago.Path.User { .init(contract: contract, userId: userId) }
}
