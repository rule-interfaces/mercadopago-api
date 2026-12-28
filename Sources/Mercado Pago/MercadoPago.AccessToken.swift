extension MercadoPago {
    @frozen public struct AccessToken: Hashable, Sendable {
        public let text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}

extension MercadoPago.AccessToken: CustomStringConvertible {
    public var description: String { "hidden" }
}

extension MercadoPago.AccessToken: CustomDebugStringConvertible {
    public var debugDescription: String { description }
}

extension MercadoPago.AccessToken: CustomReflectable {
    public var customMirror: Mirror { Mirror(self, children: []) }
}
