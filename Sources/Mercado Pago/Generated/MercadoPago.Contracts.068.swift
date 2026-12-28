public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Instore.Qr.Seller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collectors: Collectors.Interface, Sendable {
        public protocol Interface {
            var pos: MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos { get }
            var stores: MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores { get }
        }
    }
}

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors: HTTP.Interface {}
