public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Payouts.Transactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func create(payoutId: String, transactionId: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.V1.Payouts.Transactions.Cancel: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Payouts.Transactions.Cancel.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/payouts"
        \.payoutId
        "transactions"
        \.transactionId
        "cancel"
    }
}
