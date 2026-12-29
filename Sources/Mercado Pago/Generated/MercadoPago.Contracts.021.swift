public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Payouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            var cancel: MercadoPagoContracts.API.V1.Payouts.Transactions.Cancel { get }
            func list(payoutId: String) async throws(MercadoPago.Failure) -> JSON
        }
    }
}

extension MercadoPagoContracts.API.V1.Payouts.Transactions: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Payouts.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payouts"
        \.payoutId
        "transactions"
    }
}
