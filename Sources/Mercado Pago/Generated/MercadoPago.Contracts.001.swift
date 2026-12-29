public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Checkout.Preferences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Expire: Expire.Interface, Sendable {
        public protocol Interface {
            func create(id: String) async throws(MercadoPago.Failure) -> MercadoPago.Preference
        }
    }
}

extension MercadoPagoContracts.API.Checkout.Preferences.Expire: HTTP.Interface {}

extension MercadoPagoContracts.API.Checkout.Preferences.Expire.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "checkout/preferences"
        \.id
        "expire"
    }
}
