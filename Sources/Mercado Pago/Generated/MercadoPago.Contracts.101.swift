public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.PostPurchase.V1.Claims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var sendMessage: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage { get }
            var openDispute: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.OpenDispute { get }
            var evidences: MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences { get }
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions: HTTP.Interface {}
