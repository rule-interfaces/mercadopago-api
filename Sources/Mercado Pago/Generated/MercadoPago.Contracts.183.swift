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
    public func get(
        _ query: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetQuery,
        _ headers: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetHeaders
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get {
        try await self.contract.v2.walletConnect.agreements.get(agreementId: self.agreementId, query, headers)
    }

    public func delete(
        _ query: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteQuery,
        _ headers: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteHeaders
    ) async throws(MercadoPago.Failure) {
        try await self.contract.v2.walletConnect.agreements.delete(agreementId: self.agreementId, query, headers)
    }

    public func payerToken(
        _ headers: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerTokenHeaders,
        _ request: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerToken
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.PayerToken {
        try await self.contract.v2.walletConnect.agreements.payerToken(agreementId: self.agreementId, headers, request)
    }
}
