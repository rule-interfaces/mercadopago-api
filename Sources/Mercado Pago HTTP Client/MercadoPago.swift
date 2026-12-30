#if HTTPClient
    public import Clock_Concurrency
    public import HTTP
    public import HTTP_Client
    import HTTP_Router
    public import IETF_RFC_3986
    public import IETF_RFC_6749
    import IETF_RFC_6750
    public import IETF_RFC_9110
    import IETF_RFC_9207
    public import Mercado_Pago
    public import OAuth

    extension MercadoPago {
        public static var origin: IETF.RFC.`3986`.URI {
            IETF.RFC.`3986`.URI(unchecked: "https://api.mercadopago.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI = MercadoPago.origin,
            token: MercadoPago.Token,
            payouts: MercadoPago.Payouts? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            Self.protecting(payouts, over: try client.origin(origin).bearer(token: token.text))
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI = MercadoPago.origin,
            key: MercadoPago.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client.origin(origin).header(HTTP.Field(name: MercadoPago.Key.field, value: try .init(key.text)))
        }

        public static func client<Store>(
            at origin: IETF.RFC.`3986`.URI = MercadoPago.origin,
            credential: OAuth.Credential<Store>,
            payouts: MercadoPago.Payouts? = nil,
            over client: HTTP.Client
        ) -> HTTP.Client {
            Self.protecting(payouts, over: Self.once(by: credential, over: client.origin(origin)))
        }
    }

    extension MercadoPago {
        public static func server(
            over client: HTTP.Client,
            wall: Clock.Wall
        ) throws(OAuth.Error) -> OAuth.Server {
            let issuer: IETF.RFC.`9207`.Issuer
            do throws(IETF.RFC.`6749`.Error) {
                issuer = try IETF.RFC.`9207`.Issuer("https://auth.mercadopago.com")
            } catch {
                throw .issuer
            }
            let metadata = OAuth.Server.Metadata(
                issuer: issuer,
                token: try OAuth.Endpoint(IETF.RFC.`3986`.URI(unchecked: "https://api.mercadopago.com/oauth/token")),
                authorization: try OAuth.Endpoint(IETF.RFC.`3986`.URI(unchecked: "https://auth.mercadopago.com/authorization"))
            )
            return OAuth.Server(metadata, over: client, wall: wall)
        }

        public static var platform: IETF.RFC.`6749`.Parameter { .init(name: "platform_id", value: "mp") }
    }

    extension MercadoPago {
        private static func protecting(_ payouts: MercadoPago.Payouts?, over client: HTTP.Client) -> HTTP.Client {
            guard let payouts else { return client }
            return client.prepared { request throws(HTTP.Client.Error) in payouts.prepared(request) }
        }

        private static func once<Store>(by credential: OAuth.Credential<Store>, over client: HTTP.Client) -> HTTP.Client {
            client.authorized(wrapping: { client in
                let renewing = client.authorized(by: credential)
                return HTTP.Client(
                    send: { request throws(HTTP.Client.Error) in
                        guard request.method != .get else { return try await renewing.send(request) }
                        return try await client.send(try await Self.authorized(request, by: credential))
                    },
                    streaming: HTTP.Client.Streaming { request throws(HTTP.Client.Error) in
                        guard request.method != .get else { return try await renewing.stream(request) }
                        return try await client.stream(try await Self.authorized(request, by: credential))
                    }
                )
            })
        }

        private static func authorized<Store>(
            _ request: HTTP.Router.Request,
            by credential: OAuth.Credential<Store>
        ) async throws(HTTP.Client.Error) -> HTTP.Router.Request {
            let token: OAuth.Token
            do throws(OAuth.Error) {
                token = try await credential.token()
            } catch {
                switch error {
                case .refused, .ended: return request
                case .client(let error): throw error
                default: throw .unreachable
                }
            }
            var request = request
            request.headers.remove(.authorization)
            request.headers.append(
                HTTP.Field(name: .authorization, value: .init(unchecked: token.access.value.authorizationHeaderValue()))
            )
            return request
        }
    }
#endif
