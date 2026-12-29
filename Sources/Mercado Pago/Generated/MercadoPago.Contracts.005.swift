public import Coder
import Coder_Macros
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

extension MercadoPagoContracts.API.V1.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.PaymentSearchResult
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Payments.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payments/search"
        HTTP.Query.form(MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.V1.Payments.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Payments.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sort: String
        public var criteria: MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.Criteria
        public var externalReference: String?
        public var range: MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.Range?
        public var beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        public var storeId: String?
        public var posId: String?
        @Named("collector.id")
        public var collectorId: String?
        @Named("payer.id")
        public var payerId: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            sort: String,
            criteria: MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.Criteria,
            externalReference: String? = nil,
            range: MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.Range? = nil,
            beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil,
            storeId: String? = nil,
            posId: String? = nil,
            collectorId: String? = nil,
            payerId: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.sort = sort
            self.criteria = criteria
            self.externalReference = externalReference
            self.range = range
            self.beginDate = beginDate
            self.endDate = endDate
            self.status = status
            self.storeId = storeId
            self.posId = posId
            self.collectorId = collectorId
            self.payerId = payerId
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.Criteria {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery.Range {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery {
    public enum Criteria: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MercadoPagoContracts.API.V1.Payments.Search.Request.ListQuery {
    public enum Range: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dateCreated = "date_created"
        case dateLastUpdated = "date_last_updated"
        case moneyReleaseDate = "money_release_date"
    }
}
