public import Mercado_Pago_Types

extension MercadoPago.Path.V2.WalletConnect {
    public struct Agreements: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V2.WalletConnect {
    public var agreements: MercadoPago.Path.V2.WalletConnect.Agreements { .init(contract: contract) }
}

extension MercadoPago.Path.V2.WalletConnect.Agreements {
    public func create(
        _ query: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateQuery,
        _ headers: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateHeaders,
        _ request: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Create {
        try await self.contract.v2.walletConnect.agreements.create(query, headers, request)
    }
}
