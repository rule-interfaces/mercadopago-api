public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase {
    public struct V1: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.PostPurchase {
    public var v1: MercadoPago.Path.PostPurchase.V1 { .init(contract: contract) }
}
