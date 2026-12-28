public import Coder
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedPayment: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var payments: [JSON]?
        public var walletPayment: MercadoPago.AdvancedPayment.WalletPayment?
        public var disbursements: [JSON]?
        public var payer: MercadoPago.AdvancedPayment.Payer?
        public var siteId: String?
        public var binaryMode: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64? = nil,
            payments: [JSON]? = nil,
            walletPayment: MercadoPago.AdvancedPayment.WalletPayment? = nil,
            disbursements: [JSON]? = nil,
            payer: MercadoPago.AdvancedPayment.Payer? = nil,
            siteId: String? = nil,
            binaryMode: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.payments = payments
            self.walletPayment = walletPayment
            self.disbursements = disbursements
            self.payer = payer
            self.siteId = siteId
            self.binaryMode = binaryMode
            self.dateCreated = dateCreated
            self.dateLastUpdated = dateLastUpdated
        }
    }
}

extension MercadoPago.AdvancedPayment.Payer: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": token.map { _ in "hidden" } as Any,
                "typeToken": typeToken as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MercadoPago.AdvancedPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletPayment: Hashable, Sendable, JSON.Coded {
        public var transactionAmount: JSON.Decimal?
        public var description: String?
        public var externalReference: String?

        public init(transactionAmount: JSON.Decimal? = nil, description: String? = nil, externalReference: String? = nil) {
            self.transactionAmount = transactionAmount
            self.description = description
            self.externalReference = externalReference
        }
    }
}

extension MercadoPago.AdvancedPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var typeToken: String?

        public init(token: String? = nil, typeToken: String? = nil) {
            self.token = token
            self.typeToken = typeToken
        }
    }
}
