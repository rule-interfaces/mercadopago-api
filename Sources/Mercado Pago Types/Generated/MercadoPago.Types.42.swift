public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantOrder: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var status: MercadoPago.MerchantOrder.Status?
        public var externalReference: String?
        public var preferenceId: String?
        public var payments: [MercadoPago.MerchantOrder.Payments]?
        public var items: [JSON]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totalAmount: JSON.Decimal?
        public var paidAmount: JSON.Decimal?
        public var refundedAmount: JSON.Decimal?
        public var shipping: JSON?
        public var notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var orderStatus: MercadoPago.MerchantOrder.OrderStatus?
        public var marketplace: String?
        public var applicationId: String?
        public var siteId: MercadoPago.MerchantOrder.SiteId?
        public var sponsorId: Int64?
        public var collector: MercadoPago.MerchantOrder.Collector?
        public var payer: MercadoPago.MerchantOrder.Payer?
        public var shipments: [JSON]?
        public var payouts: [JSON]?
        public var additionalInfo: String?
        public var shippingCost: JSON.Decimal?
        public var canceled: Bool?

        public init(
            id: Int64? = nil,
            status: MercadoPago.MerchantOrder.Status? = nil,
            externalReference: String? = nil,
            preferenceId: String? = nil,
            payments: [MercadoPago.MerchantOrder.Payments]? = nil,
            items: [JSON]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalAmount: JSON.Decimal? = nil,
            paidAmount: JSON.Decimal? = nil,
            refundedAmount: JSON.Decimal? = nil,
            shipping: JSON? = nil,
            notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            orderStatus: MercadoPago.MerchantOrder.OrderStatus? = nil,
            marketplace: String? = nil,
            applicationId: String? = nil,
            siteId: MercadoPago.MerchantOrder.SiteId? = nil,
            sponsorId: Int64? = nil,
            collector: MercadoPago.MerchantOrder.Collector? = nil,
            payer: MercadoPago.MerchantOrder.Payer? = nil,
            shipments: [JSON]? = nil,
            payouts: [JSON]? = nil,
            additionalInfo: String? = nil,
            shippingCost: JSON.Decimal? = nil,
            canceled: Bool? = nil
        ) {
            self.id = id
            self.status = status
            self.externalReference = externalReference
            self.preferenceId = preferenceId
            self.payments = payments
            self.items = items
            self.dateCreated = dateCreated
            self.lastUpdated = lastUpdated
            self.totalAmount = totalAmount
            self.paidAmount = paidAmount
            self.refundedAmount = refundedAmount
            self.shipping = shipping
            self.notificationUrl = notificationUrl
            self.orderStatus = orderStatus
            self.marketplace = marketplace
            self.applicationId = applicationId
            self.siteId = siteId
            self.sponsorId = sponsorId
            self.collector = collector
            self.payer = payer
            self.shipments = shipments
            self.payouts = payouts
            self.additionalInfo = additionalInfo
            self.shippingCost = shippingCost
            self.canceled = canceled
        }
    }
}

extension MercadoPago.MerchantOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opened": .opened
            case "closed": .closed
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opened: "opened"
        case .closed: "closed"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension MercadoPago.MerchantOrder.Payments.CurrencyId {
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

extension MercadoPago.MerchantOrder.Payments {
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

extension MercadoPago.MerchantOrder.OrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment_required": .paymentRequired
            case "payment_in_process": .paymentInProcess
            case "paid": .paid
            case "partially_paid": .partiallyPaid
            case "partially_refunded": .partiallyRefunded
            case "pending_cancel": .pendingCancel
            case "cancelled": .cancelled
            case "refunded": .refunded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentRequired: "payment_required"
        case .paymentInProcess: "payment_in_process"
        case .paid: "paid"
        case .partiallyPaid: "partially_paid"
        case .partiallyRefunded: "partially_refunded"
        case .pendingCancel: "pending_cancel"
        case .cancelled: "cancelled"
        case .refunded: "refunded"
        case .other(let value): value
        }
    }
}

extension MercadoPago.MerchantOrder.SiteId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MLA": .mla
            case "MLB": .mlb
            case "MLM": .mlm
            case "MLC": .mlc
            case "MCO": .mco
            case "MPE": .mpe
            case "MLU": .mlu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mla: "MLA"
        case .mlb: "MLB"
        case .mlm: "MLM"
        case .mlc: "MLC"
        case .mco: "MCO"
        case .mpe: "MPE"
        case .mlu: "MLU"
        case .other(let value): value
        }
    }
}

extension MercadoPago.MerchantOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opened
        case closed
        case expired
        case other(String)
    }
}

extension MercadoPago.MerchantOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payments: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var transactionAmount: JSON.Decimal?
        public var totalPaidAmount: JSON.Decimal?
        public var shippingCost: JSON.Decimal?
        public var currencyId: MercadoPago.MerchantOrder.Payments.CurrencyId?
        public var status: String?
        public var statusDetail: String?
        public var operationType: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateApproved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64? = nil,
            transactionAmount: JSON.Decimal? = nil,
            totalPaidAmount: JSON.Decimal? = nil,
            shippingCost: JSON.Decimal? = nil,
            currencyId: MercadoPago.MerchantOrder.Payments.CurrencyId? = nil,
            status: String? = nil,
            statusDetail: String? = nil,
            operationType: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateApproved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.transactionAmount = transactionAmount
            self.totalPaidAmount = totalPaidAmount
            self.shippingCost = shippingCost
            self.currencyId = currencyId
            self.status = status
            self.statusDetail = statusDetail
            self.operationType = operationType
            self.dateCreated = dateCreated
            self.dateApproved = dateApproved
        }
    }
}

extension MercadoPago.MerchantOrder {
    public enum OrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentRequired
        case paymentInProcess
        case paid
        case partiallyPaid
        case partiallyRefunded
        case pendingCancel
        case cancelled
        case refunded
        case other(String)
    }
}

extension MercadoPago.MerchantOrder {
    public enum SiteId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mla
        case mlb
        case mlm
        case mlc
        case mco
        case mpe
        case mlu
        case other(String)
    }
}

extension MercadoPago.MerchantOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collector: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var email: String?
        public var nickname: String?

        public init(id: Int64? = nil, email: String? = nil, nickname: String? = nil) {
            self.id = id
            self.email = email
            self.nickname = nickname
        }
    }
}

extension MercadoPago.MerchantOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var email: String?
        public var nickname: String?

        public init(id: Int64? = nil, email: String? = nil, nickname: String? = nil) {
            self.id = id
            self.email = email
            self.nickname = nickname
        }
    }
}
