public import Coder
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Decimal
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.PaymentMethods {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installments: Installments.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MercadoPagoContracts.API.V1.PaymentMethods.Installments.Request.ListQuery
            ) async throws(MercadoPago.Failure) -> [MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply.List]
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Installments: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.PaymentMethods.Installments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_methods/installments"
        HTTP.Query.form(MercadoPagoContracts.API.V1.PaymentMethods.Installments.Request.ListQuery.self)
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Installments {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Installments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paymentMethodId: String
        public var amount: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var issuerId: String?
        public var bin: String?

        public init(paymentMethodId: String, amount: Coder::Coder.Text<Decimal::Decimal.Format128>, issuerId: String? = nil, bin: String? = nil) {
            self.paymentMethodId = paymentMethodId
            self.amount = amount
            self.issuerId = issuerId
            self.bin = bin
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Installments {
    public enum Reply {}
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var paymentMethodId: String?
        public var paymentTypeId: String?
        public var issuer: MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply.List.Issuer?
        public var payerCosts: [MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply.List.PayerCosts]?

        public init(
            paymentMethodId: String? = nil,
            paymentTypeId: String? = nil,
            issuer: MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply.List.Issuer? = nil,
            payerCosts: [MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply.List.PayerCosts]? = nil
        ) {
            self.paymentMethodId = paymentMethodId
            self.paymentTypeId = paymentTypeId
            self.issuer = issuer
            self.payerCosts = payerCosts
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issuer: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension MercadoPagoContracts.API.V1.PaymentMethods.Installments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayerCosts: Hashable, Sendable, JSON.Coded {
        public var installments: Int64?
        public var installmentRate: JSON.Decimal?
        public var discountRate: JSON.Decimal?
        public var reimbursementRate: JSON.Decimal?
        public var labels: [String]?
        public var totalAmount: JSON.Decimal?
        public var installmentAmount: JSON.Decimal?

        public init(
            installments: Int64? = nil,
            installmentRate: JSON.Decimal? = nil,
            discountRate: JSON.Decimal? = nil,
            reimbursementRate: JSON.Decimal? = nil,
            labels: [String]? = nil,
            totalAmount: JSON.Decimal? = nil,
            installmentAmount: JSON.Decimal? = nil
        ) {
            self.installments = installments
            self.installmentRate = installmentRate
            self.discountRate = discountRate
            self.reimbursementRate = reimbursementRate
            self.labels = labels
            self.totalAmount = totalAmount
            self.installmentAmount = installmentAmount
        }
    }
}
