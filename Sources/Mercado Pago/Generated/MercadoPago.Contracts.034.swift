public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Account.SettlementReport {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedule: Schedule.Interface, Sendable {
        public protocol Interface {
            func create() async throws(MercadoPago.Failure)
            func delete() async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Schedule: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Schedule.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account/settlement_report/schedule"
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Schedule.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/account/settlement_report/schedule"
    }
}
