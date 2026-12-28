public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceBackUrls: Hashable, Sendable, JSON.Coded {
        public var success: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pending: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var failure: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(success: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, pending: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, failure: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.success = success
            self.pending = pending
            self.failure = failure
        }
    }
}
