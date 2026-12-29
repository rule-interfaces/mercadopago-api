public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthorizedPayments: AuthorizedPayments.Interface, Sendable {
        public protocol Interface {
            var search: MercadoPagoContracts.API.AuthorizedPayments.Search { get }
            func get(id: Int64) async throws(MercadoPago.Failure) -> MercadoPago.AuthorizedPayment
        }
    }
}

extension MercadoPagoContracts.API.AuthorizedPayments: HTTP.Interface {}

extension MercadoPagoContracts.API.AuthorizedPayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("authorized_payments/search")
        "authorized_payments"
        \.id
    }
}
