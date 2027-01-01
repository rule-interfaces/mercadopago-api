extension MercadoPago.Webhook.Signature {
    @frozen public enum Error: Swift.Error, Hashable {
        case missing
        case mismatch
    }
}
