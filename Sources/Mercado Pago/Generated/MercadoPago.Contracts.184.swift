public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Point: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var point: MercadoPago.Path.Point { .init(contract: contract) }
}
