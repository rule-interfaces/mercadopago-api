public import Coder
public import IETF_RFC_3986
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
        returnUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        externalFlowId: String,
        clientId: String? = nil,
        externalUser: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create.ExternalUser? = nil,
        agreementData: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create.AgreementData? = nil,
        xPlatformId: String? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Create {
        try await self.contract.v2.walletConnect.agreements.create(
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateQuery(clientId: clientId),
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateHeaders(xPlatformId: xPlatformId),
            MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create(returnUri: returnUri, externalFlowId: externalFlowId, externalUser: externalUser, agreementData: agreementData)
        )
    }
}
