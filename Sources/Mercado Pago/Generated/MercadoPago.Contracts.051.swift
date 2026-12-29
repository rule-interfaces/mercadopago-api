public import Coder
import Coder_Macros
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V2.WalletConnect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agreements: Agreements.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateQuery,
                _ headers: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateHeaders,
                _ request: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Create
            func get(
                agreementId: String,
                _ query: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetQuery,
                _ headers: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetHeaders
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get
            func delete(
                agreementId: String,
                _ query: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteQuery,
                _ headers: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteHeaders
            ) async throws(MercadoPago.Failure)
            func payerToken(
                agreementId: String,
                _ headers: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerTokenHeaders,
                _ request: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerToken
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.PayerToken
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements: HTTP.Interface {}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/wallet_connect/agreements"
        HTTP.Query.form(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateQuery.self)
        HTTP.Header.record(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/wallet_connect/agreements"
        \.agreementId
        HTTP.Query.form(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetQuery.self)
        HTTP.Header.record(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetHeaders.self)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/wallet_connect/agreements"
        \.agreementId
        HTTP.Query.form(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteQuery.self)
        HTTP.Header.record(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteHeaders.self)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.PayerToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/wallet_connect/agreements"
        \.agreementId
        "payer_token"
        HTTP.Header.record(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerTokenHeaders.self)
        HTTP.Body.json(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerToken.self)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements {
    public enum Request {}
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("client.id")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xPlatformId: String?

        public init(xPlatformId: String? = nil) {
            self.xPlatformId = xPlatformId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var returnUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var externalFlowId: String
        public var externalUser: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create.ExternalUser?
        public var agreementData: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create.AgreementData?

        public init(
            returnUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            externalFlowId: String,
            externalUser: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create.ExternalUser? = nil,
            agreementData: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create.AgreementData? = nil
        ) {
            self.returnUri = returnUri
            self.externalFlowId = externalFlowId
            self.externalUser = externalUser
            self.agreementData = agreementData
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("client.id")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xPlatformId: String?

        public init(xPlatformId: String? = nil) {
            self.xPlatformId = xPlatformId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("client.id")
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xPlatformId: String?

        public init(xPlatformId: String? = nil) {
            self.xPlatformId = xPlatformId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    public struct PayerTokenHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xPlatformId: String?

        public init(xPlatformId: String? = nil) {
            self.xPlatformId = xPlatformId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayerToken: Hashable, Sendable, JSON.Coded {
        public var code: String?

        public init(code: String? = nil) {
            self.code = code
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agreementId: String?
        public var agreementUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(agreementId: String? = nil, agreementUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.agreementId = agreementId
            self.agreementUri = agreementUri
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCanceled: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateExpire: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validationCode: String?
        public var approvalUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var externalFlowId: String?
        public var externalUser: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.ExternalUser?
        public var agreementData: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.AgreementData?
        public var siteId: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.SiteId?
        public var applicationId: String?
        public var collectorId: Int64?
        public var modelVersion: Int64?

        public init(
            id: String? = nil,
            status: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCanceled: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateExpire: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validationCode: String? = nil,
            approvalUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            externalFlowId: String? = nil,
            externalUser: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.ExternalUser? = nil,
            agreementData: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.AgreementData? = nil,
            siteId: MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.SiteId? = nil,
            applicationId: String? = nil,
            collectorId: Int64? = nil,
            modelVersion: Int64? = nil
        ) {
            self.id = id
            self.status = status
            self.dateCreated = dateCreated
            self.dateCanceled = dateCanceled
            self.dateExpire = dateExpire
            self.validationCode = validationCode
            self.approvalUri = approvalUri
            self.redirectUri = redirectUri
            self.externalFlowId = externalFlowId
            self.externalUser = externalUser
            self.agreementData = agreementData
            self.siteId = siteId
            self.applicationId = applicationId
            self.collectorId = collectorId
            self.modelVersion = modelVersion
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayerToken: Hashable, Sendable, JSON.Coded {
        public var payerToken: String?

        public init(payerToken: String? = nil) {
            self.payerToken = payerToken
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateHeaders {
    public static var names: [String] { ["x-platform-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xPlatformId: values.xPlatformId)
    }

    public var values: Values { .init(xPlatformId: xPlatformId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-platform-id")
        public var xPlatformId: String?

        public init(xPlatformId: String? = nil) {
            self.xPlatformId = xPlatformId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalUser: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var description: String?

        public init(id: String? = nil, description: String? = nil) {
            self.id = id
            self.description = description
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgreementData: Hashable, Sendable, JSON.Coded {
        public var validationAmount: JSON.Decimal?
        public var description: String?

        public init(validationAmount: JSON.Decimal? = nil, description: String? = nil) {
            self.validationAmount = validationAmount
            self.description = description
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetHeaders {
    public static var names: [String] { ["x-platform-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xPlatformId: values.xPlatformId)
    }

    public var values: Values { .init(xPlatformId: xPlatformId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-platform-id")
        public var xPlatformId: String?

        public init(xPlatformId: String? = nil) {
            self.xPlatformId = xPlatformId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "cancelled": .cancelled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .cancelled: "cancelled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get.SiteId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MLA": .mla
            case "MLB": .mlb
            case "MLM": .mlm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mla: "MLA"
        case .mlb: "MLB"
        case .mlm: "MLM"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case cancelled
        case expired
        case other(String)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalUser: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var description: String?

        public init(id: String? = nil, description: String? = nil) {
            self.id = id
            self.description = description
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgreementData: Hashable, Sendable, JSON.Coded {
        public var validationAmount: JSON.Decimal?
        public var description: String?

        public init(validationAmount: JSON.Decimal? = nil, description: String? = nil) {
            self.validationAmount = validationAmount
            self.description = description
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.Get {
    public enum SiteId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mla
        case mlb
        case mlm
        case other(String)
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteHeaders {
    public static var names: [String] { ["x-platform-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xPlatformId: values.xPlatformId)
    }

    public var values: Values { .init(xPlatformId: xPlatformId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-platform-id")
        public var xPlatformId: String?

        public init(xPlatformId: String? = nil) {
            self.xPlatformId = xPlatformId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerTokenHeaders {
    public static var names: [String] { ["x-platform-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xPlatformId: values.xPlatformId)
    }

    public var values: Values { .init(xPlatformId: xPlatformId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerTokenHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-platform-id")
        public var xPlatformId: String?

        public init(xPlatformId: String? = nil) {
            self.xPlatformId = xPlatformId
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Request.PayerToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "code": code.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect.Agreements.Reply.PayerToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "payerToken": payerToken.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
