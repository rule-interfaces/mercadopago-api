#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Router
    import IETF_RFC_4648
    public import IETF_RFC_8032
    import IETF_RFC_9110
    public import Mercado_Pago

    extension MercadoPago {
        // UNFROZEN: Mercado Pago may offer further ways to protect a payout
        public enum Payouts: Sendable {
            case signed(by: IETF.RFC.`8032`.Ed25519.PrivateKey)
            case test
        }
    }

    extension MercadoPago.Payouts {
        private static let creations = ["/v1/payouts", "/v1/transaction-intents/process"]

        func prepared(_ request: HTTP.Router.Request) -> HTTP.Router.Request {
            guard let path = request.target.reference?.prefix(while: { $0 != "?" }),
                path == "/v1/payouts" || ["/v1/payouts/", "/v1/transaction-intents/"].contains(where: path.hasPrefix)
            else { return request }
            var request = request
            switch self {
            case .test:
                request.headers.append(Self.field("X-test-token", "true"))

            case .signed(let key):
                guard request.method == .post, Self.creations.contains(String(path)) else { return request }
                let signature = key.signature(for: (request.content ?? []).map(\.bitPattern)).rawRepresentation
                request.headers.append(Self.field("X-signature", signature.map(Byte.init(bitPattern:)).base64.encoded()))
                request.headers.append(Self.field("X-enforce-signature", "true"))
            }
            return request
        }

        private static func field(_ name: String, _ value: String) -> HTTP.Field {
            HTTP.Field(name: .init(unchecked: name), value: .init(unchecked: value))
        }
    }
#endif
