public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Instore.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Qr: Qr.Interface, Sendable {
        public protocol Interface {
            var seller: MercadoPagoContracts.API.Instore.Orders.Qr.Seller { get }
        }
    }
}

extension MercadoPagoContracts.API.Instore.Orders.Qr: HTTP.Interface {}
