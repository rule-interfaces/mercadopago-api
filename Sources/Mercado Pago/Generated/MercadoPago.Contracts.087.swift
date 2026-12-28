public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Terminals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var list: MercadoPagoContracts.API.Terminals.V1.List { get }
            var setup: MercadoPagoContracts.API.Terminals.V1.Setup { get }
            var actions: MercadoPagoContracts.API.Terminals.V1.Actions { get }
        }
    }
}

extension MercadoPagoContracts.API.Terminals.V1: HTTP.Interface {}
