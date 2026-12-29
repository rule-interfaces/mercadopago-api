public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pos: Pos.Interface, Sendable {
        public protocol Interface {
            func list(userId: Int64) async throws(MercadoPago.Failure) -> JSON
        }
    }
}

extension MercadoPagoContracts.API.Users.Pos: HTTP.Interface {}

extension MercadoPagoContracts.API.Users.Pos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.userId
        "pos"
    }
}
