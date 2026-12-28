public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API.Point {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntegrationApi: IntegrationApi.Interface, Sendable {
        public protocol Interface {
            var devices: MercadoPagoContracts.API.Point.IntegrationApi.Devices { get }
            var paymentIntents: MercadoPagoContracts.API.Point.IntegrationApi.PaymentIntents { get }
            var refund: MercadoPagoContracts.API.Point.IntegrationApi.Refund { get }
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi: HTTP.Interface {}
