public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pos: Pos.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.Pos.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Pos.Reply.List
            func create(_ request: MercadoPagoContracts.API.Pos.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.POS
            func get(id: String) async throws(MercadoPago.Failure) -> MercadoPago.POS
            func update(id: String, _ request: MercadoPagoContracts.API.Pos.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.POS
            func delete(id: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Pos: HTTP.Interface {}

extension MercadoPagoContracts.API.Pos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "pos"
        HTTP.Query.form(MercadoPagoContracts.API.Pos.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.Pos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pos"
        HTTP.Body.json(MercadoPagoContracts.API.Pos.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.Pos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "pos"
        \.id
    }
}

extension MercadoPagoContracts.API.Pos.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "pos"
        \.id
        HTTP.Body.json(MercadoPagoContracts.API.Pos.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.Pos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "pos"
        \.id
    }
}

extension MercadoPagoContracts.API.Pos {
    public enum Request {}
}

extension MercadoPagoContracts.API.Pos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var externalId: String?
        public var externalStoreId: String?
        public var storeId: String?
        public var category: Int64?

        public init(externalId: String? = nil, externalStoreId: String? = nil, storeId: String? = nil, category: Int64? = nil) {
            self.externalId = externalId
            self.externalStoreId = externalStoreId
            self.storeId = storeId
            self.category = category
        }
    }
}

extension MercadoPagoContracts.API.Pos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var storeId: String
        public var externalId: String?
        public var externalStoreId: String?
        public var category: Int64?
        public var fixedAmount: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            name: String,
            storeId: String,
            externalId: String? = nil,
            externalStoreId: String? = nil,
            category: Int64? = nil,
            fixedAmount: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.storeId = storeId
            self.externalId = externalId
            self.externalStoreId = externalStoreId
            self.category = category
            self.fixedAmount = fixedAmount
            self.url = url
        }
    }
}

extension MercadoPagoContracts.API.Pos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var storeId: String
        public var externalId: String?
        public var externalStoreId: String?
        public var category: Int64?
        public var fixedAmount: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            name: String,
            storeId: String,
            externalId: String? = nil,
            externalStoreId: String? = nil,
            category: Int64? = nil,
            fixedAmount: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.storeId = storeId
            self.externalId = externalId
            self.externalStoreId = externalStoreId
            self.category = category
            self.fixedAmount = fixedAmount
            self.url = url
        }
    }
}

extension MercadoPagoContracts.API.Pos {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Pos.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var paging: MercadoPago.Pagination?
        public var results: [MercadoPago.POS]?

        public init(paging: MercadoPago.Pagination? = nil, results: [MercadoPago.POS]? = nil) {
            self.paging = paging
            self.results = results
        }
    }
}
