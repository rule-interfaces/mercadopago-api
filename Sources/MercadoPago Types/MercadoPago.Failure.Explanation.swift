import IETF_RFC_8259

extension MercadoPago.Failure {
    @frozen public struct Explanation: Hashable, Sendable {
        public var error: String?
        public var message: String?
        public var causes: [MercadoPago.Failure.Cause]

        public init(error: String? = nil, message: String? = nil, causes: [MercadoPago.Failure.Cause] = []) {
            self.error = error
            self.message = message
            self.causes = causes
        }
    }
}

extension MercadoPago.Failure.Explanation {
    var isEmpty: Bool { error == nil && message == nil && causes.isEmpty }

    init(_ value: IETF.RFC.`8259`.Value?) {
        let object = value?.object
        let causes = (object?["cause"]?.array.map(Array.init) ?? []) + (object?["errors"]?.array.map(Array.init) ?? [])
        self.init(
            error: object?["error"]?.string ?? object?["code"]?.string,
            message: object?["message"]?.string,
            causes: causes.compactMap(MercadoPago.Failure.Cause.init(value:))
        )
    }

    var value: IETF.RFC.`8259`.Value {
        var object = IETF.RFC.`8259`.Object()
        if let error { object["error"] = .string(error) }
        if let message { object["message"] = .string(message) }
        if !causes.isEmpty {
            var list = IETF.RFC.`8259`.Array()
            for cause in causes { list.append(cause.value) }
            object["cause"] = .array(list)
        }
        return .object(object)
    }
}
