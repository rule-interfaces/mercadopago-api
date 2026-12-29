public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Payout: Sendable {
        package let contract: MercadoPagoContracts.API
        package let payoutId: String
    }
}

extension MercadoPago.Path.V1 {
    public func payout(_ payoutId: String) -> MercadoPago.Path.V1.Payout { .init(contract: contract, payoutId: payoutId) }
}
