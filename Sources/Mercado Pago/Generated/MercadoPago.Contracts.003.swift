public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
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

extension MercadoPagoContracts.API.Checkout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preferences: Preferences.Interface, Sendable {
        public protocol Interface {
            var expire: MercadoPagoContracts.API.Checkout.Preferences.Expire { get }
            var search: MercadoPagoContracts.API.Checkout.Preferences.Search { get }
            func create(_ request: MercadoPagoContracts.API.Checkout.Preferences.Request.Create) async throws(MercadoPago.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MercadoPago.Preference>
            func get(id: String) async throws(MercadoPago.Failure) -> MercadoPago.Preference
            func update(id: String, _ request: MercadoPagoContracts.API.Checkout.Preferences.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.Preference
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences: HTTP.Interface {}

extension MercadoPagoContracts.API.Checkout.Preferences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "checkout/preferences"
        HTTP.Body.json(MercadoPagoContracts.API.Checkout.Preferences.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<MercadoPago.Preference.Codec>>, MercadoPago.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(MercadoPago.Preference.coder)), or: MercadoPago.Failure.refusal)
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("checkout/preferences/search")
        "checkout/preferences"
        \.id
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "checkout/preferences"
        \.id
        HTTP.Body.json(MercadoPagoContracts.API.Checkout.Preferences.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences {
    public enum Request {}
}

extension MercadoPagoContracts.API.Checkout.Preferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [MercadoPago.PreferenceItem]
        public var payer: MercadoPago.PreferencePayer?
        public var paymentMethods: MercadoPago.PreferencePaymentMethods?
        public var shipments: MercadoPago.PreferenceShipments?
        public var backUrls: MercadoPago.PreferenceBackUrls?
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statementDescriptor: String?
        public var additionalInfo: String?
        public var autoReturn: MercadoPagoContracts.API.Checkout.Preferences.Request.Create.AutoReturn?
        public var externalReference: String?
        public var expires: Bool?
        public var expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var marketplace: String?
        public var marketplaceFee: JSON.Decimal?
        public var differentialPricing: MercadoPagoContracts.API.Checkout.Preferences.Request.Create.DifferentialPricing?
        public var binaryMode: Bool?

        @inline(never)
        public init(
            items: [MercadoPago.PreferenceItem],
            payer: MercadoPago.PreferencePayer? = nil,
            paymentMethods: MercadoPago.PreferencePaymentMethods? = nil,
            shipments: MercadoPago.PreferenceShipments? = nil,
            backUrls: MercadoPago.PreferenceBackUrls? = nil,
            notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statementDescriptor: String? = nil,
            additionalInfo: String? = nil,
            autoReturn: MercadoPagoContracts.API.Checkout.Preferences.Request.Create.AutoReturn? = nil,
            externalReference: String? = nil,
            expires: Bool? = nil,
            expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplace: String? = nil,
            marketplaceFee: JSON.Decimal? = nil,
            differentialPricing: MercadoPagoContracts.API.Checkout.Preferences.Request.Create.DifferentialPricing? = nil,
            binaryMode: Bool? = nil
        ) {
            self.items = items
            self.payer = payer
            self.paymentMethods = paymentMethods
            self.shipments = shipments
            self.backUrls = backUrls
            self.notificationUrl = notificationUrl
            self.statementDescriptor = statementDescriptor
            self.additionalInfo = additionalInfo
            self.autoReturn = autoReturn
            self.externalReference = externalReference
            self.expires = expires
            self.expirationDateFrom = expirationDateFrom
            self.expirationDateTo = expirationDateTo
            self.marketplace = marketplace
            self.marketplaceFee = marketplaceFee
            self.differentialPricing = differentialPricing
            self.binaryMode = binaryMode
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var items: [MercadoPago.PreferenceItem]
        public var payer: MercadoPago.PreferencePayer?
        public var paymentMethods: MercadoPago.PreferencePaymentMethods?
        public var shipments: MercadoPago.PreferenceShipments?
        public var backUrls: MercadoPago.PreferenceBackUrls?
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statementDescriptor: String?
        public var additionalInfo: String?
        public var autoReturn: MercadoPagoContracts.API.Checkout.Preferences.Request.Update.AutoReturn?
        public var externalReference: String?
        public var expires: Bool?
        public var expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var marketplace: String?
        public var marketplaceFee: JSON.Decimal?
        public var differentialPricing: MercadoPagoContracts.API.Checkout.Preferences.Request.Update.DifferentialPricing?
        public var binaryMode: Bool?

        @inline(never)
        public init(
            items: [MercadoPago.PreferenceItem],
            payer: MercadoPago.PreferencePayer? = nil,
            paymentMethods: MercadoPago.PreferencePaymentMethods? = nil,
            shipments: MercadoPago.PreferenceShipments? = nil,
            backUrls: MercadoPago.PreferenceBackUrls? = nil,
            notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statementDescriptor: String? = nil,
            additionalInfo: String? = nil,
            autoReturn: MercadoPagoContracts.API.Checkout.Preferences.Request.Update.AutoReturn? = nil,
            externalReference: String? = nil,
            expires: Bool? = nil,
            expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplace: String? = nil,
            marketplaceFee: JSON.Decimal? = nil,
            differentialPricing: MercadoPagoContracts.API.Checkout.Preferences.Request.Update.DifferentialPricing? = nil,
            binaryMode: Bool? = nil
        ) {
            self.items = items
            self.payer = payer
            self.paymentMethods = paymentMethods
            self.shipments = shipments
            self.backUrls = backUrls
            self.notificationUrl = notificationUrl
            self.statementDescriptor = statementDescriptor
            self.additionalInfo = additionalInfo
            self.autoReturn = autoReturn
            self.externalReference = externalReference
            self.expires = expires
            self.expirationDateFrom = expirationDateFrom
            self.expirationDateTo = expirationDateTo
            self.marketplace = marketplace
            self.marketplaceFee = marketplaceFee
            self.differentialPricing = differentialPricing
            self.binaryMode = binaryMode
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Request.Create.AutoReturn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Request.Create {
    public enum AutoReturn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case all
        case other(String)
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DifferentialPricing: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Request.Update.AutoReturn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Request.Update {
    public enum AutoReturn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case all
        case other(String)
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DifferentialPricing: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}
