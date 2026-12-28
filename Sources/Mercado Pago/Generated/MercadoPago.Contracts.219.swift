public import MercadoPago_Types

extension MercadoPago.Path {
    public struct Users: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var users: MercadoPago.Path.Users { .init(contract: contract) }
}
