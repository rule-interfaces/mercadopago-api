public import MercadoPago_Types

extension MercadoPago.Path {
    public struct V2: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var v2: MercadoPago.Path.V2 { .init(contract: contract) }
}
