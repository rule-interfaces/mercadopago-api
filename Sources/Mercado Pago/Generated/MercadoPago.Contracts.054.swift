public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WalletConnect: WalletConnect.Interface, Sendable {
        public protocol Interface {
            var agreements: MercadoPagoContracts.API.V2.WalletConnect.Agreements { get }
            var discounts: MercadoPagoContracts.API.V2.WalletConnect.Discounts { get }
            var coupons: MercadoPagoContracts.API.V2.WalletConnect.Coupons { get }
        }
    }
}

extension MercadoPagoContracts.API.V2.WalletConnect: HTTP.Interface {}
