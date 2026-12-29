public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentIntents: PaymentIntents.Interface, Sendable {
        public protocol Interface {
            func create(
                deviceid: String,
                _ request: MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPago.PointPaymentIntent
            func delete(deviceid: String, paymentintentid: String) async throws(MercadoPago.Failure)
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents: HTTP.Interface {}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "point/integration-api/devices"
        \.deviceid
        "payment-intents"
        HTTP.Body.json(MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "point/integration-api/devices"
        \.deviceid
        "payment-intents"
        \.paymentintentid
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents {
    public enum Request {}
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var description: String?
        public var payment: MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create.Payment?
        public var printOnTerminal: Bool?

        public init(
            amount: Int64,
            description: String? = nil,
            payment: MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create.Payment? = nil,
            printOnTerminal: Bool? = nil
        ) {
            self.amount = amount
            self.description = description
            self.payment = payment
            self.printOnTerminal = printOnTerminal
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create.Payment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit_card": .creditCard
            case "debit_card": .debitCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditCard: "credit_card"
        case .debitCard: "debit_card"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create.Payment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditCard
        case debitCard
        case other(String)
    }
}

extension MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        public var installments: Int64?
        public var type: MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create.Payment.TypeValue?

        public init(installments: Int64? = nil, type: MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Request.Create.Payment.TypeValue? = nil) {
            self.installments = installments
            self.type = type
        }
    }
}
