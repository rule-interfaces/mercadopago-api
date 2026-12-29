public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Account.SettlementReport {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func get(taskId: String) async throws(MercadoPago.Failure) -> MercadoPago.ReportTask
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Task: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Task.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account/settlement_report/task"
        \.taskId
    }
}
