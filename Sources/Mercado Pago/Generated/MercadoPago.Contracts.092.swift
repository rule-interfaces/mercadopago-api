public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mpmobile: Mpmobile.Interface, Sendable {
        public protocol Interface {
            var instore: MercadoPagoContracts.API.Mpmobile.Instore { get }
        }
    }
}

extension MercadoPagoContracts.API.Mpmobile: HTTP.Interface {}
