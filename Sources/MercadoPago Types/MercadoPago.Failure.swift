public import IETF_RFC_9110

extension MercadoPago {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, MercadoPago.Failure.Explanation)
        case limited(seconds: Int64?, MercadoPago.Failure.Explanation)
        case unreachable
        case unreadable
    }
}
