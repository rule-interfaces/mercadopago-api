#if HTTPClient
    import Byte
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_4648
    import IETF_RFC_6749
    import IETF_RFC_8032
    import IETF_RFC_9110
    import Mercado_Pago
    import Mercado_Pago_HTTP_Client
    import OAuth
    import Testing
    import Time

    @Suite struct `MercadoPago Tests` {}

    extension `MercadoPago Tests` {
        actor Desk {
            private(set) var asked: [HTTP.Router.Request] = []
            private var tokens = 0
            private let status: IETF.RFC.`9110`.Status

            init(answering status: IETF.RFC.`9110`.Status = .ok) { self.status = status }

            func answer(_ request: HTTP.Router.Request) -> HTTP.Router.Response {
                asked.append(request)
                guard request.target.reference == "https://api.mercadopago.com/oauth/token" else {
                    return .init(status: status, content: Self.bytes("{}"))
                }
                tokens += 1
                return .init(
                    status: .ok,
                    content: Self.bytes(
                        #"{"access_token":"APP_USR-\#(tokens)","token_type":"bearer","expires_in":15552000,"refresh_token":"TG-\#(tokens)","live_mode":true}"#
                    )
                )
            }

            static func bytes(_ text: Swift.String) -> [Byte] { text.utf8.map(Byte.init(bitPattern:)) }

            nonisolated var network: HTTP.Client { HTTP.Client.answered { request in await self.answer(request) } }
        }

        struct Count: RandomNumberGenerator {
            private var count: UInt64 = 0

            mutating func next() -> UInt64 {
                count += 1
                return count &* 0x9E37_79B9_7F4A_7C15
            }
        }

        static let token = MercadoPago.Token("APP_USR-token")
        static let key = "0d5020ed-1af6-469c-ae06-c3bec19954bb"
        static let start = Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 0))

        static func path(_ client: HTTP.Client) -> MercadoPago.Path { MercadoPago.Path(MercadoPago.API(over: client)) }

        static func values(_ name: Swift.String, of request: HTTP.Router.Request?) -> [Swift.String]? {
            request?.headers[.init(unchecked: name)].map(\.text)
        }

        static func text(_ request: HTTP.Router.Request?) -> Swift.String {
            Swift::String(decoding: (request?.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        static func pay(_ path: MercadoPago.Path) async throws {
            _ = try await path.v1.payouts.create(
                xIdempotencyKey: .init(text: Self.key),
                externalReference: "PAYOUT-001",
                transactions: [.init(amount: try .init(text: "100.50"), currencyId: .ars)]
            )
        }

        @Test
        func `the access token goes in its header and never in the address`() async throws {
            let desk = Desk()
            _ = try await Self.path(try MercadoPago.client(token: Self.token, over: desk.network)).v1.payment(1).get()
            let request = await desk.asked.first

            #expect(request?.target.reference == "https://api.mercadopago.com/v1/payments/1")
            #expect(Self.values("Authorization", of: request) == ["Bearer APP_USR-token"])
            #expect(Self.values("X-Public-Key", of: request) == [])
        }

        @Test
        func `a card token is asked for with the public key alone`() async throws {
            let desk = Desk()
            _ = try await Self.path(try MercadoPago.client(key: .init("APP_USR-public"), over: desk.network)).v1.cardTokens.create(
                cardNumber: "4111111111111111",
                expirationMonth: 12,
                expirationYear: 2028,
                securityCode: "123",
                cardholder: .init(name: "JOHN DOE")
            )
            let request = await desk.asked.first

            #expect(Self.values("X-Public-Key", of: request) == ["APP_USR-public"])
            #expect(Self.values("Authorization", of: request) == [])
        }

        @Test
        func `a payout in production is signed over the bytes that are sent`() async throws {
            let desk = Desk()
            let pair = try IETF.RFC.`8032`.Ed25519.PrivateKey(rawRepresentation: Array(0..<32))
            try await Self.pay(Self.path(try MercadoPago.client(token: Self.token, payouts: .signed(by: pair), over: desk.network)))
            let request = await desk.asked.first
            let text = try #require(Self.values("X-signature", of: request)?.first)
            let signature = try #require([Byte](base64Encoded: text)).map(\.bitPattern)

            #expect(pair.publicKey.isValidSignature(signature, for: (request?.content ?? []).map(\.bitPattern)))
            #expect(Self.text(request) == #"{"external_reference":"PAYOUT-001","transactions":[{"amount":100.50,"currency_id":"ARS"}]}"#)
            #expect(Self.values("X-enforce-signature", of: request) == ["true"])
            #expect(Self.values("X-test-token", of: request) == [])
            #expect(Self.values("X-Idempotency-Key", of: request) == [Self.key])
        }

        @Test
        func `a payout in test mode says so and is not signed, and no other call says it`() async throws {
            let desk = Desk()
            let path = Self.path(try MercadoPago.client(token: Self.token, payouts: .test, over: desk.network))
            try await Self.pay(path)
            _ = try await path.v1.transactionIntent("1").get()
            _ = try await path.v1.payment(1).get()
            let asked = await desk.asked

            #expect(asked.map { Self.values("X-test-token", of: $0) } == [["true"], ["true"], []])
            #expect(asked.allSatisfy { Self.values("X-signature", of: $0) == [] })
        }

        @Test
        func `a call that moves money is sent once, also where its token is refused`() async throws {
            let desk = Desk(answering: .unauthorized)
            let client = try OAuth.Client(.init("app"), authentication: .post(OAuth.Hidden(.init("secret"))))
            let credential = OAuth.Credential(
                grantedBy: try MercadoPago.server(over: desk.network, wall: Self.start),
                to: client,
                in: OAuth.Store.Memory()
            )
            let path = Self.path(MercadoPago.client(credential: credential, over: desk.network))

            await #expect(throws: MercadoPago.Failure.refused(.unauthorized, .init())) { try await Self.pay(path) }
            var calls = await desk.asked.filter { $0.target.reference?.hasSuffix("/v1/payouts") == true }
            #expect(calls.count == 1)
            #expect(Self.values("Authorization", of: calls.first) == ["Bearer APP_USR-1"])

            await #expect(throws: MercadoPago.Failure.refused(.unauthorized, .init())) { _ = try await path.v1.payment(1).get() }
            calls = await desk.asked.filter { $0.target.reference?.hasSuffix("/v1/payments/1") == true }
            #expect(calls.map { Self.values("Authorization", of: $0) } == [["Bearer APP_USR-1"], ["Bearer APP_USR-2"]])
        }

        @Test(arguments: [IETF.RFC.`9110`.Method.get, .post])
        func `a call whose address is at another host goes without the token`(method: IETF.RFC.`9110`.Method) async throws {
            let desk = Desk()
            let client = try OAuth.Client(.init("app"), authentication: .post(OAuth.Hidden(.init("secret"))))
            let credential = OAuth.Credential(
                grantedBy: try MercadoPago.server(over: desk.network, wall: Self.start),
                to: client,
                in: OAuth.Store.Memory()
            )
            let elsewhere = IETF.RFC.`3986`.URI(unchecked: "https://files.example.com/a")
            let reaching = MercadoPago.client(credential: credential, over: desk.network).reaching(elsewhere)
            _ = try await reaching.send(HTTP.Router.Request(method: method, target: .resource(elsewhere)))
            let asked = await desk.asked

            #expect(asked.map(\.target.reference) == [elsewhere.value])
            #expect(Self.values("Authorization", of: asked.first) == [])
        }

        @Test
        func `a token is asked for with the client in the body, and a refresh keeps the newest refresh token`() async throws {
            let desk = Desk()
            let clock = Clock.Test()
            let server = try MercadoPago.server(over: desk.network, wall: Clock.Wall { clock.now.underlying })
            let client = try OAuth.Client(.init("app"), authentication: .post(OAuth.Hidden(.init("secret"))))
            let credential = OAuth.Credential(refreshing: OAuth.Hidden(try .init("TG-0")), by: server, as: client, in: OAuth.Store.Memory())
            let path = Self.path(MercadoPago.client(credential: credential, over: desk.network))

            _ = try await path.v1.payment(1).get()
            await clock.advance(by: .seconds(15_552_000))
            _ = try await path.v1.payment(1).get()
            let asked = await desk.asked.filter { $0.target.reference == "https://api.mercadopago.com/oauth/token" }.map(Self.text)

            #expect(asked.count == 2)
            #expect(asked.first?.contains("refresh_token=TG-0") == true)
            #expect(asked.last?.contains("refresh_token=TG-1") == true)
            #expect(asked.allSatisfy { $0.contains("client_id=app") && $0.contains("client_secret=secret") })
        }

        @Test(arguments: [IETF.RFC.`9110`.Method.get, .post])
        func `a streamed call takes the token as a call that is read whole does`(method: IETF.RFC.`9110`.Method) async throws {
            let desk = Desk()
            let client = try OAuth.Client(.init("app"), authentication: .post(OAuth.Hidden(.init("secret"))))
            let credential = OAuth.Credential(
                grantedBy: try MercadoPago.server(over: desk.network, wall: Self.start),
                to: client,
                in: OAuth.Store.Memory()
            )
            let payment = IETF.RFC.`3986`.URI(unchecked: "https://api.mercadopago.com/v1/payments/1")
            _ = try await MercadoPago.client(credential: credential, over: desk.network)
                .stream(HTTP.Router.Request(method: method, target: .resource(payment)))
            let asked = await desk.asked

            #expect(asked.last?.target.reference == payment.value)
            #expect(Self.values("Authorization", of: asked.last) == ["Bearer APP_USR-1"])
        }

        @Test
        func `a call that does not reach Mercado Pago is unreachable`() async throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }
            let path = Self.path(try MercadoPago.client(token: Self.token, over: network))

            await #expect(throws: MercadoPago.Failure.unreachable) { _ = try await path.v1.payment(1).get() }
        }

        @Test
        func `an answer that is not what the call gives is unreadable`() async throws {
            let network = HTTP.Client.answered { _ in .init(status: .ok, content: Desk.bytes("<html>")) }
            let path = Self.path(try MercadoPago.client(token: Self.token, over: network))

            await #expect(throws: MercadoPago.Failure.unreadable) { _ = try await path.v1.payment(1).get() }
        }

        @Test
        func `a seller is sent to Mercado Pago's page with the platform and a state`() throws {
            let server = try MercadoPago.server(over: Desk().network, wall: Self.start)
            var generator = Count()
            let attempt = try server.attempt(
                as: OAuth.Client(try .init("app")),
                redirect: IETF.RFC.`3986`.URI("https://myapp.com/oauth/callback"),
                extensions: [MercadoPago.platform],
                using: &generator
            )
            let address = attempt.address.value

            #expect(address.hasPrefix("https://auth.mercadopago.com/authorization?"))
            #expect(address.contains("response_type=code"))
            #expect(address.contains("platform_id=mp"))
            #expect(address.contains("state="))
        }
    }
#endif
