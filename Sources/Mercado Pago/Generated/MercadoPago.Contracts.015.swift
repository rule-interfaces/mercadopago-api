public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CardTokens: CardTokens.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MercadoPagoContracts.API.V1.CardTokens.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.CardToken
            func get(id: String) async throws(MercadoPago.Failure) -> MercadoPago.CardToken
        }
    }
}

extension MercadoPagoContracts.API.V1.CardTokens: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.CardTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/card_tokens"
        HTTP.Body.json(MercadoPagoContracts.API.V1.CardTokens.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.CardTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/card_tokens"
        \.id
    }
}

extension MercadoPagoContracts.API.V1.CardTokens {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.CardTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cardNumber: String
        public var expirationMonth: Int64
        public var expirationYear: Int64
        public var securityCode: String
        public var cardholder: MercadoPagoContracts.API.V1.CardTokens.Request.Create.Cardholder

        public init(cardNumber: String, expirationMonth: Int64, expirationYear: Int64, securityCode: String, cardholder: MercadoPagoContracts.API.V1.CardTokens.Request.Create.Cardholder) {
            self.cardNumber = cardNumber
            self.expirationMonth = expirationMonth
            self.expirationYear = expirationYear
            self.securityCode = securityCode
            self.cardholder = cardholder
        }
    }
}

extension MercadoPagoContracts.API.V1.CardTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cardholder: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var identification: MercadoPago.Identification?

        public init(name: String, identification: MercadoPago.Identification? = nil) {
            self.name = name
            self.identification = identification
        }
    }
}

extension MercadoPagoContracts.API.V1.CardTokens.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cardNumber": "hidden",
                "expirationMonth": expirationMonth as Any,
                "expirationYear": expirationYear as Any,
                "securityCode": "hidden",
                "cardholder": cardholder as Any,
            ],
            displayStyle: .struct
        )
    }
}
