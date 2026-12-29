#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Decimal
    import Email
    import HTTP
    import HTTP_Router
    import IETF_RFC_9562
    import JSON
    import JSON_Decimal
    import Mercado_Pago
    import Testing

    extension Allocations {
        private static let answering = MercadoPago.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map { Byte($0) }) })
        private static let key = Coder.Text<IETF.RFC.`9562`.UUID>(text: "0d5020ed-1af6-469c-ae06-c3bec19954bb")
        private static let mail = Coder.Text<Email.Address>(text: "customer@example.com")
        private static let amount = Coder.Text<Decimal.Format128>(text: "100.00")
        private static let recurring = MercadoPago.AutoRecurring(frequency: 1, frequencyType: .months, transactionAmount: 30, currencyId: .brl)
        private static let transaction = MercadoPago.OrderPayment(amount: amount, paymentMethod: .init(id: "pix", type: .bankTransfer))

        @Test
        func `An order and its transactions`() async {
            let api = Self.answering
            let path = MercadoPago.Path(api)
            let payments = [Self.transaction]
            let payer = MercadoPago.OrderPayer(email: Self.mail)
            let request = MercadoPagoContracts.API.V1.Orders.Request.Create(totalAmount: Self.amount, payer: payer)
            let headers = MercadoPagoContracts.API.V1.Orders.Request.CreateHeaders(xIdempotencyKey: Self.key)
            let added = MercadoPagoContracts.API.V1.Orders.Transactions.Request.Create(payments: payments)
            let marks = MercadoPagoContracts.API.V1.Orders.Transactions.Request.CreateHeaders(xIdempotencyKey: Self.key)
            let orders = path.v1.orders
            let transactions = path.v1.order("1").transactions
            Self.record(
                "MercadoPagoContracts.API.V1.Orders.Request.Create.init(totalAmount:payer:processingMode:captureMode:externalReference:description:transactions:config:items:shipment:additionalInfo:integrationData:)",
                expected: 0
            ) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Request.Create(totalAmount: Self.amount, payer: payer))
            }
            Self.record("MercadoPagoContracts.API.V1.Orders.Transactions.Request.Create.init(payments:)", expected: 0) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Transactions.Request.Create(payments: payments))
            }
            await Self.record(
                "MercadoPago.Path.V1.Orders.create(_:_:)",
                within: { do { Benchmark.consume(try await api.v1.orders.create(headers, request)) } catch {} },
                {
                    do { Benchmark.consume(try await orders.create(headers, request)) } catch {}
                }
            )
            await Self.record(
                "MercadoPago.Path.V1.Order.Transactions.create(_:_:)",
                within: { do { Benchmark.consume(try await api.v1.orders.transactions.create(orderId: "1", marks, added)) } catch {} },
                {
                    do { Benchmark.consume(try await transactions.create(marks, added)) } catch {}
                }
            )
        }

        @Test
        func `A payment`() async {
            let api = Self.answering
            let payer = MercadoPago.PaymentPayer(email: Self.mail)
            let request = MercadoPagoContracts.API.V1.Payments.Request.Create(transactionAmount: 100, payer: payer)
            let headers = MercadoPagoContracts.API.V1.Payments.Request.CreateHeaders(xIdempotencyKey: Self.key)
            let payments = MercadoPago.Path(api).v1.payments
            Self.record(
                "MercadoPagoContracts.API.V1.Payments.Request.Create.init(transactionAmount:payer:token:description:installments:paymentMethodId:issuerId:capture:binaryMode:externalReference:notificationUrl:statementDescriptor:callbackUrl:dateOfExpiration:metadata:additionalInfo:applicationFee:couponCode:couponAmount:)",
                expected: 0
            ) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Request.Create(transactionAmount: 100, payer: payer))
            }
            Self.record("MercadoPagoContracts.API.V1.Payments.Request.Create.customMirror", expected: 8) { Benchmark.consume(request.customMirror) }
            await Self.record(
                "MercadoPago.Path.V1.Payments.create(_:_:)",
                within: { do { Benchmark.consume(try await api.v1.payments.create(headers, request)) } catch {} },
                {
                    do { Benchmark.consume(try await payments.create(headers, request)) } catch {}
                }
            )
            await Self.record(
                "MercadoPago.Path.V1.Payments.createReply(_:_:)",
                within: { do { Benchmark.consume(try await api.v1.payments.create(headers, request)) } catch {} },
                {
                    do { Benchmark.consume(try await payments.createReply(headers, request)) } catch {}
                }
            )
        }

        @Test
        func `A subscription and the installments of an amount`() async {
            let api = Self.answering
            let request = MercadoPagoContracts.API.Preapproval.Request.Create(reason: "Monthly", payerEmail: Self.mail, autoRecurring: Self.recurring)
            let query = MercadoPagoContracts.API.V1.PaymentMethods.Installments.Request.ListQuery(paymentMethodId: "visa", amount: Self.amount)
            let subscriptions = MercadoPago.Path(api).preapproval
            let installments = MercadoPago.Path(api).v1.paymentMethods.installments
            Self.record("MercadoPagoContracts.API.Preapproval.Request.Create.init(reason:payerEmail:autoRecurring:preapprovalPlanId:cardTokenId:backUrl:externalReference:status:)", expected: 0) {
                Benchmark.consume(MercadoPagoContracts.API.Preapproval.Request.Create(reason: "Monthly", payerEmail: Self.mail, autoRecurring: Self.recurring))
            }
            Self.record("MercadoPagoContracts.API.Preapproval.Request.Create.customMirror", expected: 6) { Benchmark.consume(request.customMirror) }
            Self.record("MercadoPagoContracts.API.V1.PaymentMethods.Installments.Request.ListQuery.init(paymentMethodId:amount:issuerId:bin:)", expected: 0) {
                Benchmark.consume(MercadoPagoContracts.API.V1.PaymentMethods.Installments.Request.ListQuery(paymentMethodId: "visa", amount: Self.amount))
            }
            await Self.record(
                "MercadoPago.Path.Preapproval.create(reason:payerEmail:autoRecurring:preapprovalPlanId:cardTokenId:backUrl:externalReference:status:)",
                within: { do { Benchmark.consume(try await api.preapproval.create(request)) } catch {} },
                {
                    do { Benchmark.consume(try await subscriptions.create(reason: "Monthly", payerEmail: Self.mail, autoRecurring: Self.recurring)) } catch {}
                }
            )
            await Self.record(
                "MercadoPago.Path.V1.PaymentMethods.Installments.list(paymentMethodId:amount:issuerId:bin:)",
                within: { do { Benchmark.consume(try await api.v1.paymentMethods.installments.list(query)) } catch {} },
                {
                    do { Benchmark.consume(try await installments.list(paymentMethodId: "visa", amount: Self.amount)) } catch {}
                }
            )
        }

        @Test
        func `What a printed value with a secret takes`() {
            let update = MercadoPagoContracts.API.Preapproval.Request.Update()
            let card = MercadoPagoContracts.API.V1.CardTokens.Request.Create(
                cardNumber: "4111111111111111",
                expirationMonth: 12,
                expirationYear: 2028,
                securityCode: "123",
                cardholder: .init(name: "JOHN DOE")
            )
            Self.record("MercadoPagoContracts.API.Preapproval.Request.Update.customMirror", expected: 5) { Benchmark.consume(update.customMirror) }
            Self.record("MercadoPagoContracts.API.V1.CardTokens.Request.Create.customMirror", expected: 5) { Benchmark.consume(card.customMirror) }
        }
    }
#endif
