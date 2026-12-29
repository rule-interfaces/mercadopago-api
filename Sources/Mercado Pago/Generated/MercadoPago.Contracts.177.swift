public import Coder
public import IETF_RFC_3986
public import Mercado_Pago_Types

extension MercadoPago.Path.Oauth {
    public struct Token: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Oauth {
    public var token: MercadoPago.Path.Oauth.Token { .init(contract: contract) }
}

extension MercadoPago.Path.Oauth.Token {
    public func create(
        clientId: String,
        clientSecret: String,
        grantType: MercadoPagoContracts.API.Oauth.Token.Request.Create.GrantType,
        code: String? = nil,
        redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        codeVerifier: String? = nil,
        refreshToken: String? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Oauth.Token.Reply.Create {
        try await self.contract.oauth.token.create(
            MercadoPagoContracts.API.Oauth.Token.Request.Create(
                clientId: clientId,
                clientSecret: clientSecret,
                grantType: grantType,
                code: code,
                redirectUri: redirectUri,
                codeVerifier: codeVerifier,
                refreshToken: refreshToken
            )
        )
    }
}
