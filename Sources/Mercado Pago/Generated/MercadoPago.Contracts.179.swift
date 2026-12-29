public import Mercado_Pago_Types

extension MercadoPago.Path.V2 {
    public struct WalletConnect: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V2 {
    public var walletConnect: MercadoPago.Path.V2.WalletConnect { .init(contract: contract) }
}
