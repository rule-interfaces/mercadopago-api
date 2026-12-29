public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Instore {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var qr: MercadoPagoContracts.API.Instore.Orders.Qr { get }
            func confirmation(merchantOrderId: String, _ request: MercadoPagoContracts.API.Instore.Orders.Request.Confirmation) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Instore.Orders: HTTP.Interface {}

extension MercadoPagoContracts.API.Instore.Orders.Confirmation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "instore/orders"
        \.merchantOrderId
        "confirmation"
        HTTP.Body.json(MercadoPagoContracts.API.Instore.Orders.Request.Confirmation.self)
    }
}

extension MercadoPagoContracts.API.Instore.Orders {
    public enum Request {}
}

extension MercadoPagoContracts.API.Instore.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Confirmation: Hashable, Sendable, JSON.Coded {
        public var status: MercadoPagoContracts.API.Instore.Orders.Request.Confirmation.Status?

        public init(status: MercadoPagoContracts.API.Instore.Orders.Request.Confirmation.Status? = nil) {
            self.status = status
        }
    }
}

extension MercadoPagoContracts.API.Instore.Orders.Request.Confirmation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirmed": .confirmed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmed: "confirmed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Instore.Orders.Request.Confirmation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case cancelled
        case other(String)
    }
}
