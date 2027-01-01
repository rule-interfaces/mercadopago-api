extension MercadoPago.Webhook {
    @frozen public struct Secret: Hashable {
        public let text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}

extension MercadoPago.Webhook.Secret: CustomStringConvertible {
    public var description: String { "hidden" }
}

extension MercadoPago.Webhook.Secret: CustomDebugStringConvertible {
    public var debugDescription: String { description }
}

extension MercadoPago.Webhook.Secret: CustomReflectable {
    public var customMirror: Mirror { Mirror(self, children: []) }
}
