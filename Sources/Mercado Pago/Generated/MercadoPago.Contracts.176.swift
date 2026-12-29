public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Oauth: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var oauth: MercadoPago.Path.Oauth { .init(contract: contract) }
}
