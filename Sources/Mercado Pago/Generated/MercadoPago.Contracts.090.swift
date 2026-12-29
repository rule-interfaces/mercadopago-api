public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Mpmobile.Instore {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Qr: Qr.Interface, Sendable {
        public protocol Interface {
            func create(userId: Int64, externalId: String, _ request: JSON) async throws(MercadoPago.Failure)
            func delete(userId: Int64, externalId: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Mpmobile.Instore.Qr: HTTP.Interface {}

extension MercadoPagoContracts.API.Mpmobile.Instore.Qr.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "mpmobile/instore/qr"
        \.userId
        \.externalId
        HTTP.Body.json(JSON.self)
    }
}

extension MercadoPagoContracts.API.Mpmobile.Instore.Qr.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "mpmobile/instore/qr"
        \.userId
        \.externalId
    }
}
