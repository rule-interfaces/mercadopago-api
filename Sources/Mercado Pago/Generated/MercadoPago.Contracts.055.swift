public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var walletConnect: MercadoPagoContracts.API.V2.WalletConnect { get }
        }
    }
}

extension MercadoPagoContracts.API.V2: HTTP.Interface {}
