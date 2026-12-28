extension MercadoPago.Webhook.Signature {
    @frozen public enum Error: Swift.Error, Hashable, Sendable {
        case missing
        case mismatch
    }
}
