public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var releaseReport: MercadoPagoContracts.API.V1.Account.ReleaseReport { get }
            var settlementReport: MercadoPagoContracts.API.V1.Account.SettlementReport { get }
        }
    }
}

extension MercadoPagoContracts.API.V1.Account: HTTP.Interface {}
