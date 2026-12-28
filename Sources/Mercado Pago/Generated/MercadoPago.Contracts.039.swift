public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MercadoPagoContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var payments: MercadoPagoContracts.API.V1.Payments { get }
            var orders: MercadoPagoContracts.API.V1.Orders { get }
            var customers: MercadoPagoContracts.API.V1.Customers { get }
            var cardTokens: MercadoPagoContracts.API.V1.CardTokens { get }
            var chargebacks: MercadoPagoContracts.API.V1.Chargebacks { get }
            var paymentMethods: MercadoPagoContracts.API.V1.PaymentMethods { get }
            var identificationTypes: MercadoPagoContracts.API.V1.IdentificationTypes { get }
            var payouts: MercadoPagoContracts.API.V1.Payouts { get }
            var transactionIntents: MercadoPagoContracts.API.V1.TransactionIntents { get }
            var account: MercadoPagoContracts.API.V1.Account { get }
            var advancedPayments: MercadoPagoContracts.API.V1.AdvancedPayments { get }
        }
    }
}

extension MercadoPagoContracts.API.V1: HTTP.Interface {}
