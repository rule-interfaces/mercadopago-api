public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores.Pos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func create(userId: Int64, externalStoreId: String, externalPosId: String, _ request: JSON) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores.Pos.Orders: HTTP.Interface {}

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores.Pos.Orders.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "instore/qr/seller/collectors"
        \.userId
        "stores"
        \.externalStoreId
        "pos"
        \.externalPosId
        "orders"
        HTTP.Body.json(JSON.self)
    }
}
