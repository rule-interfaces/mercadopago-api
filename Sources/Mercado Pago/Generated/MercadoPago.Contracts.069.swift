public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Instore.Qr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Seller: Seller.Interface, Sendable {
        public protocol Interface {
            var collectors: MercadoPagoContracts.API.Instore.Qr.Seller.Collectors { get }
        }
    }
}

extension MercadoPagoContracts.API.Instore.Qr.Seller: HTTP.Interface {}
