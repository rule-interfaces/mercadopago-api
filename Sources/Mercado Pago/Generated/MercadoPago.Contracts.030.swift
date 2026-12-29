public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReleaseReport: ReleaseReport.Interface, Sendable {
        public protocol Interface {
            var config: MercadoPagoContracts.API.V1.Account.ReleaseReport.Config { get }
            var search: MercadoPagoContracts.API.V1.Account.ReleaseReport.Search { get }
            var task: MercadoPagoContracts.API.V1.Account.ReleaseReport.Task { get }
            var schedule: MercadoPagoContracts.API.V1.Account.ReleaseReport.Schedule { get }
            var list: MercadoPagoContracts.API.V1.Account.ReleaseReport.List { get }
            func listReleaseReport() async throws(MercadoPago.Failure) -> MercadoPago.ReportListResult
            func create(_ request: MercadoPagoContracts.API.V1.Account.ReleaseReport.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.ReportTask
            func get(fileName: String) async throws(MercadoPago.Failure) -> String
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.ReleaseReport: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Account.ReleaseReport.ListReleaseReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account/release_report"
    }
}

extension MercadoPagoContracts.API.V1.Account.ReleaseReport.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account/release_report"
        HTTP.Body.json(MercadoPagoContracts.API.V1.Account.ReleaseReport.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Account.ReleaseReport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/account/release_report/config", "v1/account/release_report/list", "v1/account/release_report/search")
        "v1/account/release_report"
        \.fileName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, MercadoPago.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: MercadoPago.Failure.refusal)
    }
}

extension MercadoPagoContracts.API.V1.Account.ReleaseReport {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Account.ReleaseReport.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.beginDate = beginDate
            self.endDate = endDate
        }
    }
}
