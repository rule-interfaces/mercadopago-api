public import MercadoPago_Types

extension MercadoPago.Path {
    public struct Instore: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var instore: MercadoPago.Path.Instore { .init(contract: contract) }
}
