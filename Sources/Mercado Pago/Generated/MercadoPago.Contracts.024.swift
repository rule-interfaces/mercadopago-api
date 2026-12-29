public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransactionIntents: TransactionIntents.Interface, Sendable {
        public protocol Interface {
            var process: MercadoPagoContracts.API.V1.TransactionIntents.Process { get }
            func get(id: String) async throws(MercadoPago.Failure) -> JSON
        }
    }
}

extension MercadoPagoContracts.API.V1.TransactionIntents: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.TransactionIntents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transaction-intents"
        \.id
    }
}
