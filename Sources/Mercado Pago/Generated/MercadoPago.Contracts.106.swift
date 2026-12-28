public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.PostPurchase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var claims: MercadoPagoContracts.API.PostPurchase.V1.Claims { get }
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1: HTTP.Interface {}
