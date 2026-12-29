public import Mercado_Pago_Types

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public struct Actions: Sendable {
        package let contract: MercadoPagoContracts.API
        package let claimId: Int64
    }
}

extension MercadoPago.Path.PostPurchase.V1.Claim {
    public var actions: MercadoPago.Path.PostPurchase.V1.Claim.Actions { .init(contract: contract, claimId: claimId) }
}
