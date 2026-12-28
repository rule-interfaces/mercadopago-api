public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preference: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var initPoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var items: [MercadoPago.PreferenceItem]?
        public var payer: MercadoPago.PreferencePayer?
        public var paymentMethods: MercadoPago.PreferencePaymentMethods?
        public var backUrls: MercadoPago.PreferenceBackUrls?
        public var externalReference: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totalAmount: JSON.Decimal?
        public var expires: Bool?
        public var expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var collectorId: Int64?
        public var clientId: String?
        public var marketplace: String?
        public var marketplaceFee: JSON.Decimal?

        public init(
            id: String? = nil,
            initPoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            items: [MercadoPago.PreferenceItem]? = nil,
            payer: MercadoPago.PreferencePayer? = nil,
            paymentMethods: MercadoPago.PreferencePaymentMethods? = nil,
            backUrls: MercadoPago.PreferenceBackUrls? = nil,
            externalReference: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalAmount: JSON.Decimal? = nil,
            expires: Bool? = nil,
            expirationDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expirationDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            collectorId: Int64? = nil,
            clientId: String? = nil,
            marketplace: String? = nil,
            marketplaceFee: JSON.Decimal? = nil
        ) {
            self.id = id
            self.initPoint = initPoint
            self.items = items
            self.payer = payer
            self.paymentMethods = paymentMethods
            self.backUrls = backUrls
            self.externalReference = externalReference
            self.dateCreated = dateCreated
            self.lastUpdated = lastUpdated
            self.totalAmount = totalAmount
            self.expires = expires
            self.expirationDateFrom = expirationDateFrom
            self.expirationDateTo = expirationDateTo
            self.collectorId = collectorId
            self.clientId = clientId
            self.marketplace = marketplace
            self.marketplaceFee = marketplaceFee
        }
    }
}
