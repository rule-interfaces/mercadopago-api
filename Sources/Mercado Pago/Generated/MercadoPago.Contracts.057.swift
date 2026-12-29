public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Decimal
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refund: Refund.Interface, Sendable {
        public protocol Interface {
            func create(
                deviceid: String,
                _ request: MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Reply.Create
            func delete(deviceid: String, refundintentid: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund: HTTP.Interface {}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "point/integration-api/devices"
        \.deviceid
        "refund"
        HTTP.Body.json(MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "point/integration-api/devices"
        \.deviceid
        "refund"
        \.refundintentid
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund {
    public enum Request {}
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var paymentId: Int64
        public var amount: JSON.Decimal?

        public init(paymentId: Int64, amount: JSON.Decimal? = nil) {
            self.paymentId = paymentId
            self.amount = amount
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund {
    public enum Reply {}
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: String?

        public init(id: String? = nil, status: String? = nil) {
            self.id = id
            self.status = status
        }
    }
}
