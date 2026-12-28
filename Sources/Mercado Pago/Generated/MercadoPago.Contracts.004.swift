public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checkout: Checkout.Interface, Sendable {
        public protocol Interface {
            var preferences: MercadoPagoContracts.API.Checkout.Preferences { get }
        }
    }
}

extension MercadoPagoContracts.API.Checkout: HTTP.Interface {}
