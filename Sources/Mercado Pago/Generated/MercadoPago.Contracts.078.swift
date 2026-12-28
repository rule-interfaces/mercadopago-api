public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instore: Instore.Interface, Sendable {
        public protocol Interface {
            var qr: MercadoPagoContracts.API.Instore.Qr { get }
            var integrator: MercadoPagoContracts.API.Instore.Integrator { get }
            var orders: MercadoPagoContracts.API.Instore.Orders { get }
        }
    }
}

extension MercadoPagoContracts.API.Instore: HTTP.Interface {}
