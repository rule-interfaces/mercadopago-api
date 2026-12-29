public import Coder
public import Email
import Email_JSON
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MerchantOrders: MerchantOrders.Interface, Sendable {
        public protocol Interface {
            var search: MercadoPagoContracts.API.MerchantOrders.Search { get }
            func create(_ request: MercadoPagoContracts.API.MerchantOrders.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.MerchantOrder
            func get(id: Int64) async throws(MercadoPago.Failure) -> MercadoPago.MerchantOrder
            func update(id: Int64, _ request: MercadoPagoContracts.API.MerchantOrders.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.MerchantOrder
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders: HTTP.Interface {}

extension MercadoPagoContracts.API.MerchantOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "merchant_orders"
        HTTP.Body.json(MercadoPagoContracts.API.MerchantOrders.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("merchant_orders/search")
        "merchant_orders"
        \.id
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "merchant_orders"
        \.id
        HTTP.Body.json(MercadoPagoContracts.API.MerchantOrders.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.MerchantOrders {
    public enum Request {}
}

extension MercadoPagoContracts.API.MerchantOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var externalReference: String?
        public var preferenceId: String?
        public var marketplace: String?
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var sponsorId: Int64?
        public var payer: MercadoPagoContracts.API.MerchantOrders.Request.Create.Payer?
        public var siteId: MercadoPagoContracts.API.MerchantOrders.Request.Create.SiteId?
        public var items: [JSON]?
        public var additionalInfo: String?
        public var applicationId: String?

        public init(
            externalReference: String? = nil,
            preferenceId: String? = nil,
            marketplace: String? = nil,
            notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sponsorId: Int64? = nil,
            payer: MercadoPagoContracts.API.MerchantOrders.Request.Create.Payer? = nil,
            siteId: MercadoPagoContracts.API.MerchantOrders.Request.Create.SiteId? = nil,
            items: [JSON]? = nil,
            additionalInfo: String? = nil,
            applicationId: String? = nil
        ) {
            self.externalReference = externalReference
            self.preferenceId = preferenceId
            self.marketplace = marketplace
            self.notificationUrl = notificationUrl
            self.sponsorId = sponsorId
            self.payer = payer
            self.siteId = siteId
            self.items = items
            self.additionalInfo = additionalInfo
            self.applicationId = applicationId
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var externalReference: String?
        public var preferenceId: String?
        public var marketplace: String?
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var sponsorId: Int64?
        public var payer: MercadoPagoContracts.API.MerchantOrders.Request.Update.Payer?
        public var siteId: MercadoPagoContracts.API.MerchantOrders.Request.Update.SiteId?
        public var items: [JSON]?
        public var additionalInfo: String?
        public var applicationId: String?

        public init(
            externalReference: String? = nil,
            preferenceId: String? = nil,
            marketplace: String? = nil,
            notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sponsorId: Int64? = nil,
            payer: MercadoPagoContracts.API.MerchantOrders.Request.Update.Payer? = nil,
            siteId: MercadoPagoContracts.API.MerchantOrders.Request.Update.SiteId? = nil,
            items: [JSON]? = nil,
            additionalInfo: String? = nil,
            applicationId: String? = nil
        ) {
            self.externalReference = externalReference
            self.preferenceId = preferenceId
            self.marketplace = marketplace
            self.notificationUrl = notificationUrl
            self.sponsorId = sponsorId
            self.payer = payer
            self.siteId = siteId
            self.items = items
            self.additionalInfo = additionalInfo
            self.applicationId = applicationId
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Request.Create.SiteId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MLA": .mla
            case "MLB": .mlb
            case "MLM": .mlm
            case "MLC": .mlc
            case "MCO": .mco
            case "MPE": .mpe
            case "MLU": .mlu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mla: "MLA"
        case .mlb: "MLB"
        case .mlm: "MLM"
        case .mlc: "MLC"
        case .mco: "MCO"
        case .mpe: "MPE"
        case .mlu: "MLU"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(id: Int64? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.email = email
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Request.Create {
    public enum SiteId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mla
        case mlb
        case mlm
        case mlc
        case mco
        case mpe
        case mlu
        case other(String)
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Request.Update.SiteId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MLA": .mla
            case "MLB": .mlb
            case "MLM": .mlm
            case "MLC": .mlc
            case "MCO": .mco
            case "MPE": .mpe
            case "MLU": .mlu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mla: "MLA"
        case .mlb: "MLB"
        case .mlm: "MLM"
        case .mlc: "MLC"
        case .mco: "MCO"
        case .mpe: "MPE"
        case .mlu: "MLU"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(id: Int64? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.email = email
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Request.Update {
    public enum SiteId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mla
        case mlb
        case mlm
        case mlc
        case mco
        case mpe
        case mlu
        case other(String)
    }
}
