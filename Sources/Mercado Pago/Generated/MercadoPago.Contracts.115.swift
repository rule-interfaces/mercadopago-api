public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct V1: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var v1: MercadoPago.Path.V1 { .init(contract: contract) }
}
