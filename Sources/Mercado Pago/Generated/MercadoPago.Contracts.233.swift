public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct PostPurchase: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var postPurchase: MercadoPago.Path.PostPurchase { .init(contract: contract) }
}
