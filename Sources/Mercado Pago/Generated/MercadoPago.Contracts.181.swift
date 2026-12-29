public import Mercado_Pago_Types

extension MercadoPago.Path.V2.WalletConnect {
    public struct Discounts: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V2.WalletConnect {
    public var discounts: MercadoPago.Path.V2.WalletConnect.Discounts { .init(contract: contract) }
}

extension MercadoPago.Path.V2.WalletConnect.Discounts {
    public func create(
        _ headers: MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request.CreateHeaders,
        _ request: MercadoPagoContracts.API.V2.WalletConnect.Discounts.Request.Create
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Discounts.Reply.Create {
        try await self.contract.v2.walletConnect.discounts.create(headers, request)
    }
}
