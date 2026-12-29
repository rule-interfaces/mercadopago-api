#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Decimal
    import Email
    import Mercado_Pago_Types
    import Testing

    extension Allocations {
        @Test
        func `The payers and the payment of an order`() {
            let mail = Coder.Text<Email.Address>(text: "customer@example.com")
            let amount = Coder.Text<Decimal.Format128>(text: "100.00")
            let method = MercadoPago.OrderPaymentMethod(id: "pix", type: .bankTransfer)
            Self.record("MercadoPago.PaymentPayer.init(email:id:identification:type:firstName:lastName:phone:address:)", expected: 0) {
                Benchmark.consume(MercadoPago.PaymentPayer(email: mail))
            }
            Self.record("MercadoPago.OrderPayer.init(email:firstName:lastName:identification:phone:address:entityType:)", expected: 0) {
                Benchmark.consume(MercadoPago.OrderPayer(email: mail))
            }
            Self.record("MercadoPago.OrderPayment.init(amount:paymentMethod:expirationTime:dateOfExpiration:)", expected: 0) {
                Benchmark.consume(MercadoPago.OrderPayment(amount: amount, paymentMethod: method))
            }
        }

        @Test
        func `What a printed value with a secret takes`() {
            let token = MercadoPago.CardToken()
            let order = MercadoPago.Order()
            let method = MercadoPago.OrderTransactionPayment.PaymentMethod()
            Self.record("MercadoPago.CardToken.customMirror", expected: 7) { Benchmark.consume(token.customMirror) }
            Self.record("MercadoPago.Order.customMirror", expected: 12) { Benchmark.consume(order.customMirror) }
            Self.record("MercadoPago.OrderTransactionPayment.PaymentMethod.customMirror", expected: 5) { Benchmark.consume(method.customMirror) }
        }
    }
#endif
