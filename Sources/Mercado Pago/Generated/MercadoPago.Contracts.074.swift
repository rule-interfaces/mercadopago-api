public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Instore.Orders.Qr.Seller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collectors: Collectors.Interface, Sendable {
        public protocol Interface {
            var pos: MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos { get }
        }
    }
}

extension MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors: HTTP.Interface {}
