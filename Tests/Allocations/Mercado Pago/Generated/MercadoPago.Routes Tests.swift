#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mercado_Pago
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MercadoPagoContracts.API.Checkout.Preferences.Expire.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Checkout.Preferences.Expire.Create.route) }
            Self.record("MercadoPagoContracts.API.Checkout.Preferences.Search.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Checkout.Preferences.Search.List.route) }
            Self.record("MercadoPagoContracts.API.Checkout.Preferences.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Checkout.Preferences.Create.route) }
            Self.record("MercadoPagoContracts.API.Checkout.Preferences.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Checkout.Preferences.Get.route) }
            Self.record("MercadoPagoContracts.API.Checkout.Preferences.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Checkout.Preferences.Update.route) }
            Self.record("MercadoPagoContracts.API.V1.Payments.Search.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Search.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Payments.Refunds.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Refunds.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Payments.Refunds.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Refunds.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Payments.Refunds.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Refunds.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Payments.Cancellations.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Cancellations.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Payments.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Payments.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Payments.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Payments.Update.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Transactions.Update.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Transactions.Update.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Transactions.Delete.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Transactions.Delete.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Transactions.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Transactions.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Cancel.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Cancel.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Process.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Process.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Capture.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Capture.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Refund.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Refund.route) }
            Self.record("MercadoPagoContracts.API.V1.Orders.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Orders.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Search.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Search.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Cards.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Cards.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Cards.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Cards.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Cards.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Cards.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Cards.Update.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Cards.Update.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Cards.Delete.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Cards.Delete.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Addresses.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Addresses.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Addresses.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Addresses.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Addresses.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Addresses.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Addresses.Update.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Addresses.Update.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Addresses.Delete.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Addresses.Delete.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Update.route) }
            Self.record("MercadoPagoContracts.API.V1.Customers.Delete.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Customers.Delete.route) }
            Self.record("MercadoPagoContracts.API.V1.CardTokens.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.CardTokens.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.CardTokens.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.CardTokens.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Chargebacks.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Chargebacks.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Chargebacks.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Chargebacks.Update.route) }
            Self.record("MercadoPagoContracts.API.V1.PaymentMethods.Installments.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.PaymentMethods.Installments.List.route) }
            Self.record("MercadoPagoContracts.API.V1.PaymentMethods.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.PaymentMethods.List.route) }
            Self.record("MercadoPagoContracts.API.V1.IdentificationTypes.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.IdentificationTypes.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Payouts.Transactions.Cancel.Create.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Payouts.Transactions.Cancel.Create.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Payouts.Transactions.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Payouts.Transactions.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Payouts.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Payouts.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.TransactionIntents.Process.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.TransactionIntents.Process.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.TransactionIntents.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.TransactionIntents.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Config.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Config.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Config.Create.route", expected: 2) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Config.Create.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Config.Update.route", expected: 2) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Config.Update.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Search.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Search.List.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Task.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Task.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Schedule.Create.route", expected: 2) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Schedule.Create.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Schedule.Delete.route", expected: 2) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Schedule.Delete.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.List.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.List.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.ListReleaseReport.route", expected: 2) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.ListReleaseReport.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.ReleaseReport.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.ReleaseReport.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Get.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Get.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Create.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Create.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Update.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Update.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Search.List.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Search.List.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Task.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Task.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Schedule.Create.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Schedule.Create.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Schedule.Delete.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Schedule.Delete.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.List.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.List.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.ListSettlementReport.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.ListSettlementReport.route)
            }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.Account.SettlementReport.Get.route", expected: 4) { Benchmark.consume(MercadoPagoContracts.API.V1.Account.SettlementReport.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.AdvancedPayments.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.AdvancedPayments.Create.route) }
            Self.record("MercadoPagoContracts.API.V1.AdvancedPayments.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.AdvancedPayments.Get.route) }
            Self.record("MercadoPagoContracts.API.V1.AdvancedPayments.Update.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.V1.AdvancedPayments.Update.route) }
            Self.record("MercadoPagoContracts.API.PreapprovalPlan.Search.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.PreapprovalPlan.Search.List.route) }
            Self.record("MercadoPagoContracts.API.PreapprovalPlan.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.PreapprovalPlan.Create.route) }
            Self.record("MercadoPagoContracts.API.PreapprovalPlan.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.PreapprovalPlan.Get.route) }
            Self.record("MercadoPagoContracts.API.PreapprovalPlan.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.PreapprovalPlan.Update.route) }
            Self.record("MercadoPagoContracts.API.Preapproval.Search.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Preapproval.Search.List.route) }
            Self.record("MercadoPagoContracts.API.Preapproval.Export.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Preapproval.Export.Get.route) }
            Self.record("MercadoPagoContracts.API.Preapproval.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Preapproval.Create.route) }
            Self.record("MercadoPagoContracts.API.Preapproval.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Preapproval.Get.route) }
            Self.record("MercadoPagoContracts.API.Preapproval.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Preapproval.Update.route) }
            Self.record("MercadoPagoContracts.API.AuthorizedPayments.Search.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.AuthorizedPayments.Search.List.route) }
            Self.record("MercadoPagoContracts.API.AuthorizedPayments.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.AuthorizedPayments.Get.route) }
            Self.record("MercadoPagoContracts.API.MerchantOrders.Search.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.MerchantOrders.Search.List.route) }
            Self.record("MercadoPagoContracts.API.MerchantOrders.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.MerchantOrders.Create.route) }
            Self.record("MercadoPagoContracts.API.MerchantOrders.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.MerchantOrders.Get.route) }
            Self.record("MercadoPagoContracts.API.MerchantOrders.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.MerchantOrders.Update.route) }
            Self.record("MercadoPagoContracts.API.Oauth.Token.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Oauth.Token.Create.route) }
            Self.record("MercadoPagoContracts.API.V2.WalletConnect.Agreements.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Create.route) }
            Self.record("MercadoPagoContracts.API.V2.WalletConnect.Agreements.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Get.route) }
            Self.record("MercadoPagoContracts.API.V2.WalletConnect.Agreements.Delete.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V2.WalletConnect.Agreements.Delete.route) }
            Self.record("MercadoPagoContracts.API.V2.WalletConnect.Agreements.PayerToken.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.V2.WalletConnect.Agreements.PayerToken.route)
            }
            Self.record("MercadoPagoContracts.API.V2.WalletConnect.Discounts.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V2.WalletConnect.Discounts.Create.route) }
            Self.record("MercadoPagoContracts.API.V2.WalletConnect.Coupons.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.V2.WalletConnect.Coupons.Create.route) }
            Self.record("MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Create.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Create.route)
            }
            Self.record("MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Delete.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.Point.IntegrationApi.Devices.PaymentIntents.Delete.route)
            }
            Self.record("MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Create.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Create.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Delete.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.Point.IntegrationApi.Devices.Refund.Delete.route)
            }
            Self.record("MercadoPagoContracts.API.Point.IntegrationApi.Devices.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Point.IntegrationApi.Devices.List.route) }
            Self.record("MercadoPagoContracts.API.Point.IntegrationApi.PaymentIntents.Get.route", expected: 2) {
                Benchmark.consume(MercadoPagoContracts.API.Point.IntegrationApi.PaymentIntents.Get.route)
            }
            Self.record("MercadoPagoContracts.API.Point.IntegrationApi.Refund.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Point.IntegrationApi.Refund.Get.route) }
            Self.record("MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders.Get.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders.Get.route)
            }
            Self.record("MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders.Delete.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Pos.Orders.Delete.route)
            }
            Self.record("MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores.Pos.Orders.Create.route", expected: 5) {
                Benchmark.consume(MercadoPagoContracts.API.Instore.Qr.Seller.Collectors.Stores.Pos.Orders.Create.route)
            }
            Self.record("MercadoPagoContracts.API.Instore.Integrator.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Instore.Integrator.Get.route) }
            Self.record("MercadoPagoContracts.API.Instore.Integrator.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Instore.Integrator.Update.route) }
            Self.record("MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos.Qrs.Create.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos.Qrs.Create.route)
            }
            Self.record("MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos.Qrs.CreateDynamic.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.Instore.Orders.Qr.Seller.Collectors.Pos.Qrs.CreateDynamic.route)
            }
            Self.record("MercadoPagoContracts.API.Instore.Orders.Confirmation.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Instore.Orders.Confirmation.route) }
            Self.record("MercadoPagoContracts.API.Users.Stores.Search.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Users.Stores.Search.List.route) }
            Self.record("MercadoPagoContracts.API.Users.Stores.Create.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Users.Stores.Create.route) }
            Self.record("MercadoPagoContracts.API.Users.Stores.Update.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Users.Stores.Update.route) }
            Self.record("MercadoPagoContracts.API.Users.Stores.Delete.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Users.Stores.Delete.route) }
            Self.record("MercadoPagoContracts.API.Users.Pos.List.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Users.Pos.List.route) }
            Self.record("MercadoPagoContracts.API.Pos.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Pos.List.route) }
            Self.record("MercadoPagoContracts.API.Pos.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Pos.Create.route) }
            Self.record("MercadoPagoContracts.API.Pos.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Pos.Get.route) }
            Self.record("MercadoPagoContracts.API.Pos.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Pos.Update.route) }
            Self.record("MercadoPagoContracts.API.Pos.Delete.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Pos.Delete.route) }
            Self.record("MercadoPagoContracts.API.Terminals.V1.List.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Terminals.V1.List.Get.route) }
            Self.record("MercadoPagoContracts.API.Terminals.V1.Setup.Update.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Terminals.V1.Setup.Update.route) }
            Self.record("MercadoPagoContracts.API.Terminals.V1.Actions.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Terminals.V1.Actions.Create.route) }
            Self.record("MercadoPagoContracts.API.Terminals.V1.Actions.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Terminals.V1.Actions.Get.route) }
            Self.record("MercadoPagoContracts.API.Terminals.V1.Actions.Cancel.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.Terminals.V1.Actions.Cancel.route) }
            Self.record("MercadoPagoContracts.API.Stores.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Stores.Get.route) }
            Self.record("MercadoPagoContracts.API.Mpmobile.Instore.Qr.Create.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Mpmobile.Instore.Qr.Create.route) }
            Self.record("MercadoPagoContracts.API.Mpmobile.Instore.Qr.Delete.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.Mpmobile.Instore.Qr.Delete.route) }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.List.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Search.List.route) }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Reasons.Get.route", expected: 2) { Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Reasons.Get.route) }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.StatusHistory.List.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.StatusHistory.List.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Evidences.List.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Evidences.List.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Messages.List.route", expected: 4) { Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Messages.List.route) }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Create.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.SendMessage.Create.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.OpenDispute.Create.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.OpenDispute.Create.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Create.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Actions.Evidences.Create.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Download.Get.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Download.Get.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Create.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Create.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Get.route", expected: 3) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Get.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.ExpectedResolutions.List.route", expected: 4) {
                Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.ExpectedResolutions.List.route)
            }
            Self.record("MercadoPagoContracts.API.PostPurchase.V1.Claims.Get.route", expected: 3) { Benchmark.consume(MercadoPagoContracts.API.PostPurchase.V1.Claims.Get.route) }
        }
    }
#endif
