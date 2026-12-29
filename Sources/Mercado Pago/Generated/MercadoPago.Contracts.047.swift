public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.MerchantOrders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.MerchantOrderSearchResult
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.MerchantOrders.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "merchant_orders/search"
        HTTP.Query.form(MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.MerchantOrders.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.Status?
        public var preferenceId: String?
        public var applicationId: String?
        public var payerId: Int64?
        public var sponsorId: Int64?
        public var externalReference: String?
        public var siteId: MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.SiteId?
        public var marketplace: String?
        public var dateCreatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            status: MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.Status? = nil,
            preferenceId: String? = nil,
            applicationId: String? = nil,
            payerId: Int64? = nil,
            sponsorId: Int64? = nil,
            externalReference: String? = nil,
            siteId: MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.SiteId? = nil,
            marketplace: String? = nil,
            dateCreatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.status = status
            self.preferenceId = preferenceId
            self.applicationId = applicationId
            self.payerId = payerId
            self.sponsorId = sponsorId
            self.externalReference = externalReference
            self.siteId = siteId
            self.marketplace = marketplace
            self.dateCreatedFrom = dateCreatedFrom
            self.dateCreatedTo = dateCreatedTo
            self.lastUpdatedFrom = lastUpdatedFrom
            self.lastUpdatedTo = lastUpdatedTo
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery.SiteId {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case opened
        case closed
        case expired
    }
}

extension MercadoPagoContracts.API.MerchantOrders.Search.Request.ListQuery {
    public enum SiteId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mla = "MLA"
        case mlb = "MLB"
        case mlm = "MLM"
        case mlc = "MLC"
        case mco = "MCO"
        case mpe = "MPE"
        case mlu = "MLU"
    }
}
