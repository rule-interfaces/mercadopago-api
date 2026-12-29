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

extension MercadoPagoContracts.API.AuthorizedPayments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.AuthorizedPayments.Search.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.AuthorizedPaymentSearchResult
        }
    }
}

extension MercadoPagoContracts.API.AuthorizedPayments.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.AuthorizedPayments.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorized_payments/search"
        HTTP.Query.form(MercadoPagoContracts.API.AuthorizedPayments.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.AuthorizedPayments.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.AuthorizedPayments.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var preapprovalId: String?
        public var paymentId: Int64?
        public var payerId: Int64?
        public var status: MercadoPagoContracts.API.AuthorizedPayments.Search.Request.ListQuery.Status?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            preapprovalId: String? = nil,
            paymentId: Int64? = nil,
            payerId: Int64? = nil,
            status: MercadoPagoContracts.API.AuthorizedPayments.Search.Request.ListQuery.Status? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.preapprovalId = preapprovalId
            self.paymentId = paymentId
            self.payerId = payerId
            self.status = status
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MercadoPagoContracts.API.AuthorizedPayments.Search.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.AuthorizedPayments.Search.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case processed
        case recycling
        case cancelled
    }
}
