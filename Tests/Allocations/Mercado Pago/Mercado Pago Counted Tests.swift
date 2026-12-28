#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mercado_Pago
    import Testing

    extension Allocations {
        @Test
        func `The signature of a notification`() {
            let secret = MercadoPago.Webhook.Secret("webhook-secret")
            let signature = MercadoPago.Webhook.Signature(of: "1234567890", request: "req-1", ts: "1704908010500", secret: secret)
            let header = signature.description
            Self.record("MercadoPago.Webhook.Signature.init(of:request:ts:secret:)", expected: 1) {
                Benchmark.consume(MercadoPago.Webhook.Signature(of: "1234567890", request: "req-1", ts: "1704908010500", secret: secret))
            }
            Self.record("MercadoPago.Webhook.Signature.init(_:)", expected: 2) { Benchmark.consume(MercadoPago.Webhook.Signature(header)) }
            Self.record("MercadoPago.Webhook.Signature.description", expected: 1) { Benchmark.consume(signature.description) }
            Self.record("MercadoPago.Webhook.Signature.moment", expected: 0) { Benchmark.consume(signature.moment) }
            Self.record("MercadoPago.Webhook.Signature.signs(_:request:secret:)", expected: 0) {
                Benchmark.consume(signature.signs("1234567890", request: "req-1", secret: secret))
            }
            Self.record("MercadoPago.Webhook.Signature.moment(of:id:request:secret:)", expected: 2) {
                do throws(MercadoPago.Webhook.Signature.Error) {
                    Benchmark.consume(try MercadoPago.Webhook.Signature.moment(of: header, id: "1234567890", request: "req-1", secret: secret))
                } catch {}
            }
        }
    }
#endif
