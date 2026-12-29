extension MercadoPago {
    @frozen public struct Token: Hashable, Sendable {
        public let text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}

extension MercadoPago.Token: CustomStringConvertible {
    public var description: String { "hidden" }
}

extension MercadoPago.Token: CustomDebugStringConvertible {
    public var debugDescription: String { description }
}

extension MercadoPago.Token: CustomReflectable {
    public var customMirror: Mirror { Mirror(self, children: []) }
}
