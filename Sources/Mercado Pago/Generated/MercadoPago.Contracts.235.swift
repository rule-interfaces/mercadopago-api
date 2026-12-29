public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1 {
    public struct Claims: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.PostPurchase.V1 {
    public var claims: MercadoPago.Path.PostPurchase.V1.Claims { .init(contract: contract) }
}
