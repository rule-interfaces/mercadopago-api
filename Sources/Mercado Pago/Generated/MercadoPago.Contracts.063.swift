public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func get(userId: Int64, externalPosId: String) async throws(MercadoPago.Failure) -> JSON
            func delete(userId: Int64, externalPosId: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders: HTTP.Interface {}

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "instore/qr/seller/collectors"
        \.userId
        "pos"
        \.externalPosId
        "orders"
    }
}

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "instore/qr/seller/collectors"
        \.userId
        "pos"
        \.externalPosId
        "orders"
    }
}
