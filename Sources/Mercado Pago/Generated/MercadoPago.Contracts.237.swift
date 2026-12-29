public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claims {
    public struct Reasons: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claims {
    public var reasons: MercadoPago.Path.PostPurchase.V1.Claims.Reasons { .init(contract: contract) }
}
