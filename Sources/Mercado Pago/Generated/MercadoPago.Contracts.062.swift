public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Point: Point.Interface, Sendable {
        public protocol Interface {
            var integrationApi: MercadoPagoContracts.API.Point.IntegrationApi { get }
        }
    }
}

extension MercadoPagoContracts.API.Point: HTTP.Interface {}
