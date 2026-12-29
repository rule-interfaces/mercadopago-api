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

extension MercadoPagoContracts.API.Users.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(
                userId: Int64,
                _ query: MercadoPagoContracts.API.Users.Stores.Search.Request.ListQuery
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Users.Stores.Search.Reply.List
        }
    }
}

extension MercadoPagoContracts.API.Users.Stores.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.Users.Stores.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.userId
        "stores/search"
        HTTP.Query.form(MercadoPagoContracts.API.Users.Stores.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.Users.Stores.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.Users.Stores.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var externalId: String?

        public init(externalId: String? = nil) {
            self.externalId = externalId
        }
    }
}

extension MercadoPagoContracts.API.Users.Stores.Search {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Users.Stores.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var paging: MercadoPago.Pagination?
        public var results: [MercadoPago.Store]?

        public init(paging: MercadoPago.Pagination? = nil, results: [MercadoPago.Store]? = nil) {
            self.paging = paging
            self.results = results
        }
    }
}
