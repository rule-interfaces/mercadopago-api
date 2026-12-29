public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentAdditionalInfo: Hashable, Sendable, JSON.Coded {
        public var items: [MercadoPago.PaymentItem]?
        public var payer: MercadoPago.PaymentAdditionalInfo.Payer?
        public var shipments: MercadoPago.PaymentAdditionalInfo.Shipments?

        public init(items: [MercadoPago.PaymentItem]? = nil, payer: MercadoPago.PaymentAdditionalInfo.Payer? = nil, shipments: MercadoPago.PaymentAdditionalInfo.Shipments? = nil) {
            self.items = items
            self.payer = payer
            self.shipments = shipments
        }
    }
}

extension MercadoPago.PaymentAdditionalInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var phone: MercadoPago.Phone?
        public var address: MercadoPago.Address?
        public var registrationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            phone: MercadoPago.Phone? = nil,
            address: MercadoPago.Address? = nil,
            registrationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.address = address
            self.registrationDate = registrationDate
        }
    }
}

extension MercadoPago.PaymentAdditionalInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipments: Hashable, Sendable, JSON.Coded {
        public var receiverAddress: MercadoPago.Address?

        public init(receiverAddress: MercadoPago.Address? = nil) {
            self.receiverAddress = receiverAddress
        }
    }
}
