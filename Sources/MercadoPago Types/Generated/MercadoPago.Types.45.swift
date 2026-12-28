public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct POS: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var storeId: String
        public var externalId: String?
        public var externalStoreId: String?
        public var category: Int64?
        public var fixedAmount: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var id: String?
        public var qrCode: String?
        public var qrCodeImage: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            storeId: String,
            externalId: String? = nil,
            externalStoreId: String? = nil,
            category: Int64? = nil,
            fixedAmount: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            id: String? = nil,
            qrCode: String? = nil,
            qrCodeImage: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.storeId = storeId
            self.externalId = externalId
            self.externalStoreId = externalStoreId
            self.category = category
            self.fixedAmount = fixedAmount
            self.url = url
            self.id = id
            self.qrCode = qrCode
            self.qrCodeImage = qrCodeImage
            self.dateCreated = dateCreated
            self.dateLastUpdated = dateLastUpdated
        }
    }
}
