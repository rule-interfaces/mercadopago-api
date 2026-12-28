public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var token: MercadoPagoContracts.API.Oauth.Token { get }
        }
    }
}

extension MercadoPagoContracts.API.Oauth: HTTP.Interface {}
