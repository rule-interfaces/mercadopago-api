public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Mpmobile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instore: Instore.Interface, Sendable {
        public protocol Interface {
            var qr: MercadoPagoContracts.API.Mpmobile.Instore.Qr { get }
        }
    }
}

extension MercadoPagoContracts.API.Mpmobile.Instore: HTTP.Interface {}
