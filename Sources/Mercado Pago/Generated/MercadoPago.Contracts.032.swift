public import Coder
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

extension MercadoPagoContracts.API.V1.Account.SettlementReport {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MercadoPagoContracts.API.V1.Account.SettlementReport.Search.Request.ListQuery) async throws(MercadoPago.Failure) -> MercadoPago.ReportListResult
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Search: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account/settlement_report/search"
        HTTP.Query.form(MercadoPagoContracts.API.V1.Account.SettlementReport.Search.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Search {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.beginDate = beginDate
            self.endDate = endDate
        }
    }
}
