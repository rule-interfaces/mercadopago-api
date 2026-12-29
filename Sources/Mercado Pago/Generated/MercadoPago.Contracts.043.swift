public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Preapproval {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery) async throws(MercadoPago.Failure) -> String
        }
    }
}

extension MercadoPagoContracts.API.Preapproval.Export: HTTP.Interface {}

extension MercadoPagoContracts.API.Preapproval.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "preapproval/export"
        HTTP.Query.form(MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, MercadoPago.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: MercadoPago.Failure.refusal)
    }
}

extension MercadoPagoContracts.API.Preapproval.Export {
    public enum Request {}
}

extension MercadoPagoContracts.API.Preapproval.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var collectorId: Int64
        public var preapprovalPlanId: String?
        public var status: MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.Status?
        public var sort: MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.Sort?

        public init(
            collectorId: Int64,
            preapprovalPlanId: String? = nil,
            status: MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.Status? = nil,
            sort: MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.Sort? = nil
        ) {
            self.collectorId = collectorId
            self.preapprovalPlanId = preapprovalPlanId
            self.status = status
            self.sort = sort
        }
    }
}

extension MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case authorized
        case paused
        case cancelled
    }
}

extension MercadoPagoContracts.API.Preapproval.Export.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dateCreated = "date_created"
        case lastModified = "last_modified"
    }
}
