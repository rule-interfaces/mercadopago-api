public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pos: Pos.Interface, Sendable {
        public protocol Interface {
            var orders: MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders { get }
        }
    }
}

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos: HTTP.Interface {}
