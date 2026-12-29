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

extension MercadoPagoContracts.API.PostPurchase.V1.Claims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.ClaimSearchResult
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "post-purchase/v1/claims/search"
        HTTP.Query.form(MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: Int64?
        public var type: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.TypeValue?
        public var stage: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.Stage?
        public var status: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.Status?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            id: Int64? = nil,
            type: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.TypeValue? = nil,
            stage: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.Stage? = nil,
            status: MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.Status? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.id = id
            self.type = type
            self.stage = stage
            self.status = status
            self.limit = limit
            self.offset = offset
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.Stage {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mediations
        case claims
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery {
    public enum Stage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case claim
        case dispute
        case resolution
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case opened
        case closed
        case cancelled
    }
}
