public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Decimal
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Point.IntegrationApi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refund: Refund.Interface, Sendable {
        public protocol Interface {
            func get(refundintentid: String) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Point.IntegrationApi.Refund.Reply.Get
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Refund: HTTP.Interface {}

extension MercadoPagoContracts.API.Point.IntegrationApi.Refund.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "point/integration-api/refund"
        \.refundintentid
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Refund {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Refund.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: String?
        public var paymentId: Int64?
        public var amount: JSON.Decimal?

        public init(id: String? = nil, status: String? = nil, paymentId: Int64? = nil, amount: JSON.Decimal? = nil) {
            self.id = id
            self.status = status
            self.paymentId = paymentId
            self.amount = amount
        }
    }
}
