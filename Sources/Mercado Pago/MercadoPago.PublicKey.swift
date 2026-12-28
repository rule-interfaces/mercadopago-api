public import IETF_RFC_9110

extension MercadoPago {
    @frozen public struct PublicKey: Hashable, Sendable {
        public let text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}

extension MercadoPago.PublicKey {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-Public-Key") }
}
