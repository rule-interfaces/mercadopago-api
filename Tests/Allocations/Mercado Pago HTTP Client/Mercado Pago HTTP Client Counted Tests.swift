#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Clock_Concurrency
    import HTTP_Client
    import IETF_RFC_6749
    import IETF_RFC_8032
    import IETF_RFC_9110
    import Mercado_Pago
    import Mercado_Pago_HTTP_Client
    import OAuth
    import Testing
    import Time

    extension Allocations {
        private static let network = HTTP.Client { _ throws(HTTP.Client.Error) in
            IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
        }

        @Test
        func `Origin and platform`() {
            Self.record("MercadoPago.origin", expected: 2) { Benchmark.consume(MercadoPago.origin) }
            Self.record("MercadoPago.platform", expected: 0) { Benchmark.consume(MercadoPago.platform) }
        }

        @Test
        func `Clients with a token and with a key`() {
            let network = Self.network
            let origin = MercadoPago.origin
            let token = MercadoPago.AccessToken("token")
            let key = MercadoPago.PublicKey("key")
            Self.record("MercadoPago.client(at:token:payouts:over:)", expected: 16) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try MercadoPago.client(at: origin, token: token, payouts: .test, over: network))
                } catch {}
            }
            Self.record("MercadoPago.client(at:key:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try MercadoPago.client(at: origin, key: key, over: network))
                } catch {}
            }
        }

        @Test
        func `The sign-in and a client that renews its token`() throws {
            let network = Self.network
            let origin = MercadoPago.origin
            let wall = Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 0))
            let server = try MercadoPago.server(over: network, wall: wall)
            let application = OAuth.Client(try .init("app"), authentication: .post(OAuth.Hidden(try .init("secret"))))
            let credential = OAuth.Credential(grantedBy: server, to: application, in: OAuth.Store.Memory())
            Self.record("MercadoPago.server(over:wall:)", expected: 8) {
                do throws(OAuth.Error) {
                    Benchmark.consume(try MercadoPago.server(over: network, wall: wall))
                } catch {}
            }
            Self.record("MercadoPago.client(at:credential:payouts:over:)", expected: 18) {
                Benchmark.consume(MercadoPago.client(at: origin, credential: credential, payouts: .test, over: network))
            }
        }
    }
#endif
