public import Coder
public import Decimal
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
import JSON_Decimal
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Preapproval {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.Preapproval.Search.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.SubscriptionSearchResult
        }
    }
}

extension MercadoPagoContracts.API.Preapproval.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.Preapproval.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "preapproval/search"
        HTTP.Query.form(MercadoPagoContracts.API.Preapproval.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.Preapproval.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.Preapproval.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var payerId: Int64?
        public var payerEmail: Coder::Coder.Text<Email::Email.Address>?
        public var preapprovalPlanId: String?
        public var transactionAmount: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var semaphore: String?
        public var status: MercadoPagoContracts.API.Preapproval.Search.Request.ListQuery.Status?
        public var sort: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            q: String? = nil,
            payerId: Int64? = nil,
            payerEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            preapprovalPlanId: String? = nil,
            transactionAmount: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            semaphore: String? = nil,
            status: MercadoPagoContracts.API.Preapproval.Search.Request.ListQuery.Status? = nil,
            sort: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.q = q
            self.payerId = payerId
            self.payerEmail = payerEmail
            self.preapprovalPlanId = preapprovalPlanId
            self.transactionAmount = transactionAmount
            self.semaphore = semaphore
            self.status = status
            self.sort = sort
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MercadoPagoContracts.API.Preapproval.Search.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.Preapproval.Search.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case authorized
        case paused
        case cancelled
    }
}
