public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Qrs: Qrs.Interface, Sendable {
        public protocol Interface {
            func create(userId: Int64, externalPosId: String, _ request: JSON) async throws(MercadoPago.Failure)
            func createDynamic(userId: Int64, externalPosId: String, _ request: JSON) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos.Qrs: HTTP.Interface {}

extension MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos.Qrs.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "instore/orders/qr/seller/collectors"
        \.userId
        "pos"
        \.externalPosId
        "qrs"
        HTTP.Body.json(JSON.self)
    }
}

extension MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos.Qrs.CreateDynamic: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "instore/orders/qr/seller/collectors"
        \.userId
        "pos"
        \.externalPosId
        "qrs"
        HTTP.Body.json(JSON.self)
    }
}
