public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancellations: Cancellations.Interface, Sendable {
        public protocol Interface {
            func create(id: Int64, _ request: MercadoPagoContracts.API.V1.Payments.Cancellations.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.Payment
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Cancellations: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Payments.Cancellations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/payments"
        \.id
        "cancellations"
        HTTP.Body.json(MercadoPagoContracts.API.V1.Payments.Cancellations.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Payments.Cancellations {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Payments.Cancellations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let status: MercadoPagoContracts.API.V1.Payments.Cancellations.Request.Create.Status

        public init() {
            self.status = .cancelled
        }

        private init(status: MercadoPagoContracts.API.V1.Payments.Cancellations.Request.Create.Status) {
            self.status = status
        }
    }
}

extension MercadoPagoContracts.API.V1.Payments.Cancellations.Request.Create.Status {
    public var description: String { rawValue }
}

extension MercadoPagoContracts.API.V1.Payments.Cancellations.Request.Create {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelled
    }
}
