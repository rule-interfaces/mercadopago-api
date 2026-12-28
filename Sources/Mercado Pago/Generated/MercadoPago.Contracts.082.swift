public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var stores: MercadoPagoContracts.API.Users.Stores { get }
            var pos: MercadoPagoContracts.API.Users.Pos { get }
        }
    }
}

extension MercadoPagoContracts.API.Users: HTTP.Interface {}
