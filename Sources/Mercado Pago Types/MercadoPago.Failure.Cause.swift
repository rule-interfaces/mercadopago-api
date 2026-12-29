import IETF_RFC_8259

extension MercadoPago.Failure {
    @frozen public struct Cause: Hashable, Sendable {
        public var code: String?
        public var description: String?

        public init(code: String? = nil, description: String? = nil) {
            self.code = code
            self.description = description
        }
    }
}

extension MercadoPago.Failure.Cause {
    init?(value: IETF.RFC.`8259`.Value) {
        guard let object = value.object else { return nil }
        self.init(
            code: object["code"]?.string ?? object["code"]?.number?.description,
            description: object["description"]?.string ?? object["message"]?.string
        )
    }

    var value: IETF.RFC.`8259`.Value {
        var object = IETF.RFC.`8259`.Object()
        if let code { object["code"] = .string(code) }
        if let description { object["description"] = .string(description) }
        return .object(object)
    }
}
