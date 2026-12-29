public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Checkout.Preferences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MercadoPagoContracts.API.Checkout.Preferences.Search.Request.ListQuery
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Checkout.Preferences.Search.Reply.List
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.Checkout.Preferences.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "checkout/preferences/search"
        HTTP.Query.form(MercadoPagoContracts.API.Checkout.Preferences.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.Checkout.Preferences.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var externalReference: String?
        public var marketplace: String?
        public var siteId: String?
        public var sponsorId: Int64?
        public var limit: Int64?
        public var offset: Int64?

        public init(externalReference: String? = nil, marketplace: String? = nil, siteId: String? = nil, sponsorId: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.externalReference = externalReference
            self.marketplace = marketplace
            self.siteId = siteId
            self.sponsorId = sponsorId
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Search {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Checkout.Preferences.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var elements: [MercadoPago.Preference]?
        public var paging: MercadoPago.Pagination?
        public var nextOffset: Int64?
        public var total: Int64?

        public init(elements: [MercadoPago.Preference]? = nil, paging: MercadoPago.Pagination? = nil, nextOffset: Int64? = nil, total: Int64? = nil) {
            self.elements = elements
            self.paging = paging
            self.nextOffset = nextOffset
            self.total = total
        }
    }
}
