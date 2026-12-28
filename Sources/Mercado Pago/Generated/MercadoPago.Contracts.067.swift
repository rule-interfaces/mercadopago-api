public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var pos: MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores.Pos { get }
        }
    }
}

extension MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores: HTTP.Interface {}
