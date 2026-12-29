public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Chargebacks: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var chargebacks: MercadoPago.Path.V1.Chargebacks { .init(contract: contract) }
}
