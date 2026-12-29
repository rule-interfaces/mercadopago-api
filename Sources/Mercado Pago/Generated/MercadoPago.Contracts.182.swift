public import Mercado_Pago_Types

extension MercadoPago.Path.V2.WalletConnect {
    public struct Coupons: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V2.WalletConnect {
    public var coupons: MercadoPago.Path.V2.WalletConnect.Coupons { .init(contract: contract) }
}

extension MercadoPago.Path.V2.WalletConnect.Coupons {
    public func create(
        _ headers: MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request.CreateHeaders,
        _ request: MercadoPagoContracts.API.V2.WalletConnect.Coupons.Request.Create
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Coupons.Reply.Create {
        try await self.contract.v2.walletConnect.coupons.create(headers, request)
    }
}
