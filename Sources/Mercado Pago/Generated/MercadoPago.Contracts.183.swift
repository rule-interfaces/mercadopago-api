public import Mercado_Pago_Types

extension MercadoPago.Path.V2.WalletConnect {
    public struct Agreement: Sendable {
        package let contract: MercadoPagoContracts.API
        package let agreementId: String
    }
}

extension MercadoPago.Path.V2.WalletConnect {
    public func agreement(_ agreementId: String) -> MercadoPago.Path.V2.WalletConnect.Agreement { .init(contract: contract, agreementId: agreementId) }
}

extension MercadoPago.Path.V2.WalletConnect.Agreement {
    public func get(clientId: String? = nil, xPlatformId: String? = nil) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get {
        try await self.contract.v2.walletConnect.agreements.get(
            agreementId: self.agreementId,
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetQuery(clientId: clientId),
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetHeaders(xPlatformId: xPlatformId)
        )
    }

    public func delete(clientId: String? = nil, xPlatformId: String? = nil) async throws(MercadoPago.Failure) {
        try await self.contract.v2.walletConnect.agreements.delete(
            agreementId: self.agreementId,
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteQuery(clientId: clientId),
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteHeaders(xPlatformId: xPlatformId)
        )
    }

    public func payerToken(code: String? = nil, xPlatformId: String? = nil) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.PayerToken {
        try await self.contract.v2.walletConnect.agreements.payerToken(
            agreementId: self.agreementId,
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerTokenHeaders(xPlatformId: xPlatformId),
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerToken(code: code)
        )
    }
}
