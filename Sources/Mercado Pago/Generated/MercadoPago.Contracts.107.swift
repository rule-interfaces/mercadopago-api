public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PostPurchase: PostPurchase.Interface, Sendable {
        public protocol Interface {
            var v1: MercadoPagoContracts.API.PostPurchase.V1 { get }
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase: HTTP.Interface {}
