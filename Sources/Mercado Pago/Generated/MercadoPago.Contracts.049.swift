public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MercadoPagoContracts.API.Oauth.Token.Request.Create) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Oauth.Token.Reply.Create
        }
    }
}

extension MercadoPagoContracts.API.Oauth.Token: HTTP.Interface {}

extension MercadoPagoContracts.API.Oauth.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/token"
        HTTP.Body.json(MercadoPagoContracts.API.Oauth.Token.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.Oauth.Token {
    public enum Request {}
}

extension MercadoPagoContracts.API.Oauth.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public var grantType: MercadoPagoContracts.API.Oauth.Token.Request.Create.GrantType
        public var code: String?
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var codeVerifier: String?
        public var refreshToken: String?

        public init(
            clientId: String,
            clientSecret: String,
            grantType: MercadoPagoContracts.API.Oauth.Token.Request.Create.GrantType,
            code: String? = nil,
            redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            codeVerifier: String? = nil,
            refreshToken: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.code = code
            self.redirectUri = redirectUri
            self.codeVerifier = codeVerifier
            self.refreshToken = refreshToken
        }
    }
}

extension MercadoPagoContracts.API.Oauth.Token {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Oauth.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var tokenType: String?
        public var expiresIn: Int64?
        public var scope: String?
        public var refreshToken: String?
        public var userId: Int64?
        public var publicKey: String?
        public var liveMode: Bool?

        public init(
            accessToken: String? = nil,
            tokenType: String? = nil,
            expiresIn: Int64? = nil,
            scope: String? = nil,
            refreshToken: String? = nil,
            userId: Int64? = nil,
            publicKey: String? = nil,
            liveMode: Bool? = nil
        ) {
            self.accessToken = accessToken
            self.tokenType = tokenType
            self.expiresIn = expiresIn
            self.scope = scope
            self.refreshToken = refreshToken
            self.userId = userId
            self.publicKey = publicKey
            self.liveMode = liveMode
        }
    }
}

extension MercadoPagoContracts.API.Oauth.Token.Request.Create.GrantType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "refresh_token": .refreshToken
            case "client_credentials": .clientCredentials
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .refreshToken: "refresh_token"
        case .clientCredentials: "client_credentials"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Oauth.Token.Request.Create {
    public enum GrantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case clientCredentials
        case other(String)
    }
}

extension MercadoPagoContracts.API.Oauth.Token.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": "hidden",
                "grantType": grantType as Any,
                "code": code.map { _ in "hidden" } as Any,
                "redirectUri": redirectUri as Any,
                "codeVerifier": codeVerifier.map { _ in "hidden" } as Any,
                "refreshToken": refreshToken.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MercadoPagoContracts.API.Oauth.Token.Reply.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessToken": accessToken.map { _ in "hidden" } as Any,
                "tokenType": tokenType as Any,
                "expiresIn": expiresIn as Any,
                "scope": scope as Any,
                "refreshToken": refreshToken.map { _ in "hidden" } as Any,
                "userId": userId as Any,
                "publicKey": publicKey as Any,
                "liveMode": liveMode as Any,
            ],
            displayStyle: .struct
        )
    }
}
