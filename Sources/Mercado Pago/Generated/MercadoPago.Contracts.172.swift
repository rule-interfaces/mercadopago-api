public import MercadoPago_Types

extension MercadoPago.Path {
    public struct AuthorizedPayments: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var authorizedPayments: MercadoPago.Path.AuthorizedPayments { .init(contract: contract) }
}
