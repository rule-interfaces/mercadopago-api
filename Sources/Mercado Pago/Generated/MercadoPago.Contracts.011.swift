public import Coder
public import Email
import Email_Form
import Email_JSON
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

extension MercadoPagoContracts.API.V1.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.V1.Customers.Search.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.CustomerSearchResult
        }
    }
}

extension MercadoPagoContracts.API.V1.Customers.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Customers.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers/search"
        HTTP.Query.form(MercadoPagoContracts.API.V1.Customers.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.V1.Customers.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Customers.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var limit: Int64?
        public var offset: Int64?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.email = email
            self.limit = limit
            self.offset = offset
        }
    }
}
