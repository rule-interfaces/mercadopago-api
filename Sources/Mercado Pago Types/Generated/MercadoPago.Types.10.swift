public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateApproved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var moneyReleaseDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var operationType: MercadoPago.Payment.OperationType?
        public var issuerId: String?
        public var paymentMethodId: String?
        public var paymentTypeId: MercadoPago.Payment.PaymentTypeId?
        public var status: MercadoPago.Payment.Status?
        public var statusDetail: String?
        public var currencyId: MercadoPago.Payment.CurrencyId?
        public var description: String?
        public var payer: MercadoPago.Payment.Payer?
        public var metadata: JSON?
        public var additionalInfo: JSON?
        public var externalReference: String?
        public var transactionAmount: JSON.Decimal?
        public var transactionAmountRefunded: JSON.Decimal?
        public var couponAmount: JSON.Decimal?
        public var transactionDetails: MercadoPago.Payment.TransactionDetails?
        public var captured: Bool?
        public var binaryMode: Bool?
        public var statementDescriptor: String?
        public var installments: Int64?
        public var card: MercadoPago.Payment.Card?
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var processingMode: MercadoPago.Payment.ProcessingMode?

        @inline(never)
        public init(
            id: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateApproved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            moneyReleaseDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            operationType: MercadoPago.Payment.OperationType? = nil,
            issuerId: String? = nil,
            paymentMethodId: String? = nil,
            paymentTypeId: MercadoPago.Payment.PaymentTypeId? = nil,
            status: MercadoPago.Payment.Status? = nil,
            statusDetail: String? = nil,
            currencyId: MercadoPago.Payment.CurrencyId? = nil,
            description: String? = nil,
            payer: MercadoPago.Payment.Payer? = nil,
            metadata: JSON? = nil,
            additionalInfo: JSON? = nil,
            externalReference: String? = nil,
            transactionAmount: JSON.Decimal? = nil,
            transactionAmountRefunded: JSON.Decimal? = nil,
            couponAmount: JSON.Decimal? = nil,
            transactionDetails: MercadoPago.Payment.TransactionDetails? = nil,
            captured: Bool? = nil,
            binaryMode: Bool? = nil,
            statementDescriptor: String? = nil,
            installments: Int64? = nil,
            card: MercadoPago.Payment.Card? = nil,
            notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            processingMode: MercadoPago.Payment.ProcessingMode? = nil
        ) {
            self.id = id
            self.dateCreated = dateCreated
            self.dateApproved = dateApproved
            self.dateLastUpdated = dateLastUpdated
            self.dateOfExpiration = dateOfExpiration
            self.moneyReleaseDate = moneyReleaseDate
            self.operationType = operationType
            self.issuerId = issuerId
            self.paymentMethodId = paymentMethodId
            self.paymentTypeId = paymentTypeId
            self.status = status
            self.statusDetail = statusDetail
            self.currencyId = currencyId
            self.description = description
            self.payer = payer
            self.metadata = metadata
            self.additionalInfo = additionalInfo
            self.externalReference = externalReference
            self.transactionAmount = transactionAmount
            self.transactionAmountRefunded = transactionAmountRefunded
            self.couponAmount = couponAmount
            self.transactionDetails = transactionDetails
            self.captured = captured
            self.binaryMode = binaryMode
            self.statementDescriptor = statementDescriptor
            self.installments = installments
            self.card = card
            self.notificationUrl = notificationUrl
            self.processingMode = processingMode
        }
    }
}

extension MercadoPago.Payment.OperationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "regular_payment": .regularPayment
            case "money_transfer": .moneyTransfer
            case "recurring_payment": .recurringPayment
            case "account_fund": .accountFund
            case "payment_addition": .paymentAddition
            case "cellphone_recharge": .cellphoneRecharge
            case "pos_payment": .posPayment
            case "money_exchange": .moneyExchange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regularPayment: "regular_payment"
        case .moneyTransfer: "money_transfer"
        case .recurringPayment: "recurring_payment"
        case .accountFund: "account_fund"
        case .paymentAddition: "payment_addition"
        case .cellphoneRecharge: "cellphone_recharge"
        case .posPayment: "pos_payment"
        case .moneyExchange: "money_exchange"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Payment.PaymentTypeId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_money": .accountMoney
            case "ticket": .ticket
            case "bank_transfer": .bankTransfer
            case "atm": .atm
            case "credit_card": .creditCard
            case "debit_card": .debitCard
            case "prepaid_card": .prepaidCard
            case "digital_currency": .digitalCurrency
            case "digital_wallet": .digitalWallet
            case "voucher_card": .voucherCard
            case "crypto": .crypto
            case "pix": .pix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountMoney: "account_money"
        case .ticket: "ticket"
        case .bankTransfer: "bank_transfer"
        case .atm: "atm"
        case .creditCard: "credit_card"
        case .debitCard: "debit_card"
        case .prepaidCard: "prepaid_card"
        case .digitalCurrency: "digital_currency"
        case .digitalWallet: "digital_wallet"
        case .voucherCard: "voucher_card"
        case .crypto: "crypto"
        case .pix: "pix"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Payment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "authorized": .authorized
            case "in_process": .inProcess
            case "in_mediation": .inMediation
            case "rejected": .rejected
            case "cancelled": .cancelled
            case "refunded": .refunded
            case "charged_back": .chargedBack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .authorized: "authorized"
        case .inProcess: "in_process"
        case .inMediation: "in_mediation"
        case .rejected: "rejected"
        case .cancelled: "cancelled"
        case .refunded: "refunded"
        case .chargedBack: "charged_back"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Payment.CurrencyId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARS": .ars
            case "BRL": .brl
            case "MXN": .mxn
            case "CLP": .clp
            case "COP": .cop
            case "PEN": .pen
            case "UYU": .uyu
            case "BOB": .bob
            case "PYG": .pyg
            case "USD": .usd
            case "CRC": .crc
            case "DOP": .dop
            case "HNL": .hnl
            case "NIO": .nio
            case "GTQ": .gtq
            case "VES": .ves
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ars: "ARS"
        case .brl: "BRL"
        case .mxn: "MXN"
        case .clp: "CLP"
        case .cop: "COP"
        case .pen: "PEN"
        case .uyu: "UYU"
        case .bob: "BOB"
        case .pyg: "PYG"
        case .usd: "USD"
        case .crc: "CRC"
        case .dop: "DOP"
        case .hnl: "HNL"
        case .nio: "NIO"
        case .gtq: "GTQ"
        case .ves: "VES"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Payment.Card {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cardholder: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var identification: MercadoPago.Identification?

        public init(name: String? = nil, identification: MercadoPago.Identification? = nil) {
            self.name = name
            self.identification = identification
        }
    }
}

extension MercadoPago.Payment.ProcessingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aggregator": .aggregator
            case "gateway": .gateway
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aggregator: "aggregator"
        case .gateway: "gateway"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Payment {
    public enum OperationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regularPayment
        case moneyTransfer
        case recurringPayment
        case accountFund
        case paymentAddition
        case cellphoneRecharge
        case posPayment
        case moneyExchange
        case other(String)
    }
}

extension MercadoPago.Payment {
    public enum PaymentTypeId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountMoney
        case ticket
        case bankTransfer
        case atm
        case creditCard
        case debitCard
        case prepaidCard
        case digitalCurrency
        case digitalWallet
        case voucherCard
        case crypto
        case pix
        case other(String)
    }
}

extension MercadoPago.Payment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case authorized
        case inProcess
        case inMediation
        case rejected
        case cancelled
        case refunded
        case chargedBack
        case other(String)
    }
}

extension MercadoPago.Payment {
    public enum CurrencyId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ars
        case brl
        case mxn
        case clp
        case cop
        case pen
        case uyu
        case bob
        case pyg
        case usd
        case crc
        case dop
        case hnl
        case nio
        case gtq
        case ves
        case other(String)
    }
}

extension MercadoPago.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var identification: MercadoPago.Identification?
        public var type: String?

        public init(id: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, identification: MercadoPago.Identification? = nil, type: String? = nil) {
            self.id = id
            self.email = email
            self.identification = identification
            self.type = type
        }
    }
}

extension MercadoPago.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionDetails: Hashable, Sendable, JSON.Coded {
        public var netReceivedAmount: JSON.Decimal?
        public var totalPaidAmount: JSON.Decimal?
        public var overpaidAmount: JSON.Decimal?
        public var externalResourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var installmentAmount: JSON.Decimal?

        public init(
            netReceivedAmount: JSON.Decimal? = nil,
            totalPaidAmount: JSON.Decimal? = nil,
            overpaidAmount: JSON.Decimal? = nil,
            externalResourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            installmentAmount: JSON.Decimal? = nil
        ) {
            self.netReceivedAmount = netReceivedAmount
            self.totalPaidAmount = totalPaidAmount
            self.overpaidAmount = overpaidAmount
            self.externalResourceUrl = externalResourceUrl
            self.installmentAmount = installmentAmount
        }
    }
}

extension MercadoPago.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var lastFourDigits: String?
        public var firstSixDigits: String?
        public var expirationYear: Int64?
        public var expirationMonth: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cardholder: MercadoPago.Payment.Card.Cardholder?

        public init(
            lastFourDigits: String? = nil,
            firstSixDigits: String? = nil,
            expirationYear: Int64? = nil,
            expirationMonth: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cardholder: MercadoPago.Payment.Card.Cardholder? = nil
        ) {
            self.lastFourDigits = lastFourDigits
            self.firstSixDigits = firstSixDigits
            self.expirationYear = expirationYear
            self.expirationMonth = expirationMonth
            self.dateCreated = dateCreated
            self.dateLastUpdated = dateLastUpdated
            self.cardholder = cardholder
        }
    }
}

extension MercadoPago.Payment {
    public enum ProcessingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggregator
        case gateway
        case other(String)
    }
}
