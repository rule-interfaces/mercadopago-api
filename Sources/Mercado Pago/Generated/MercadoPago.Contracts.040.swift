public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PreapprovalPlan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionPlanSearchResult
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.PreapprovalPlan.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "preapproval_plan/search"
        HTTP.Query.form(MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.PreapprovalPlan.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.Status?
        public var q: String?
        public var sort: String?
        public var criteria: MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.Criteria?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            status: MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.Status? = nil,
            q: String? = nil,
            sort: String? = nil,
            criteria: MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.Criteria? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.status = status
            self.q = q
            self.sort = sort
            self.criteria = criteria
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery.Criteria {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
    }
}

extension MercadoPagoContracts.API.PreapprovalPlan.Search.Request.ListQuery {
    public enum Criteria: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
