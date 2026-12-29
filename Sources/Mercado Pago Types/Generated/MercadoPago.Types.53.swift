public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookNotification: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var type: MercadoPago.WebhookNotification.TypeValue
        public var data: MercadoPago.WebhookNotification.Data
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userId: Int64?
        public var apiVersion: String?
        public var action: MercadoPago.WebhookNotification.Action?

        public init(
            id: Int64,
            type: MercadoPago.WebhookNotification.TypeValue,
            data: MercadoPago.WebhookNotification.Data,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userId: Int64? = nil,
            apiVersion: String? = nil,
            action: MercadoPago.WebhookNotification.Action? = nil
        ) {
            self.id = id
            self.type = type
            self.data = data
            self.dateCreated = dateCreated
            self.userId = userId
            self.apiVersion = apiVersion
            self.action = action
        }
    }
}

extension MercadoPago.WebhookNotification.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment": .payment
            case "merchant_order": .merchantOrder
            case "subscription_preapproval": .subscriptionPreapproval
            case "subscription_preapproval_plan": .subscriptionPreapprovalPlan
            case "subscription_authorized_payment": .subscriptionAuthorizedPayment
            case "point_integration_wh": .pointIntegrationWh
            case "chargebacks": .chargebacks
            case "delivery": .delivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payment: "payment"
        case .merchantOrder: "merchant_order"
        case .subscriptionPreapproval: "subscription_preapproval"
        case .subscriptionPreapprovalPlan: "subscription_preapproval_plan"
        case .subscriptionAuthorizedPayment: "subscription_authorized_payment"
        case .pointIntegrationWh: "point_integration_wh"
        case .chargebacks: "chargebacks"
        case .delivery: "delivery"
        case .other(let value): value
        }
    }
}

extension MercadoPago.WebhookNotification.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment.created": .paymentCreated
            case "payment.updated": .paymentUpdated
            case "subscription.authorized": .subscriptionAuthorized
            case "subscription.cancelled": .subscriptionCancelled
            case "order.created": .orderCreated
            case "order.updated": .orderUpdated
            case "point_integration_wh": .pointIntegrationWh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentCreated: "payment.created"
        case .paymentUpdated: "payment.updated"
        case .subscriptionAuthorized: "subscription.authorized"
        case .subscriptionCancelled: "subscription.cancelled"
        case .orderCreated: "order.created"
        case .orderUpdated: "order.updated"
        case .pointIntegrationWh: "point_integration_wh"
        case .other(let value): value
        }
    }
}

extension MercadoPago.WebhookNotification {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payment
        case merchantOrder
        case subscriptionPreapproval
        case subscriptionPreapprovalPlan
        case subscriptionAuthorizedPayment
        case pointIntegrationWh
        case chargebacks
        case delivery
        case other(String)
    }
}

extension MercadoPago.WebhookNotification {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentCreated
        case paymentUpdated
        case subscriptionAuthorized
        case subscriptionCancelled
        case orderCreated
        case orderUpdated
        case pointIntegrationWh
        case other(String)
    }
}

extension MercadoPago.WebhookNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
