public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var checkout: MercadoPagoContracts.API.Checkout { get }
            var v1: MercadoPagoContracts.API.V1 { get }
            var preapprovalPlan: MercadoPagoContracts.API.PreapprovalPlan { get }
            var preapproval: MercadoPagoContracts.API.Preapproval { get }
            var authorizedPayments: MercadoPagoContracts.API.AuthorizedPayments { get }
            var merchantOrders: MercadoPagoContracts.API.MerchantOrders { get }
            var oauth: MercadoPagoContracts.API.Oauth { get }
            var v2: MercadoPagoContracts.API.V2 { get }
            var point: MercadoPagoContracts.API.Point { get }
            var instore: MercadoPagoContracts.API.Instore { get }
            var users: MercadoPagoContracts.API.Users { get }
            var pos: MercadoPagoContracts.API.Pos { get }
            var terminals: MercadoPagoContracts.API.Terminals { get }
            var stores: MercadoPagoContracts.API.Stores { get }
            var mpmobile: MercadoPagoContracts.API.Mpmobile { get }
            var postPurchase: MercadoPagoContracts.API.PostPurchase { get }
        }
    }
}

extension MercadoPagoContracts.API: HTTP.Interface {}
