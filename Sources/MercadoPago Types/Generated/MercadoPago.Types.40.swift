public import Coder
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizedPayment: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var preapprovalId: String?
        public var status: MercadoPago.AuthorizedPayment.Status?
        public var statusDetail: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var transactionAmount: JSON.Decimal?
        public var currencyId: MercadoPago.AuthorizedPayment.CurrencyId?
        public var payment: MercadoPago.AuthorizedPayment.Payment?

        public init(
            id: Int64? = nil,
            preapprovalId: String? = nil,
            status: MercadoPago.AuthorizedPayment.Status? = nil,
            statusDetail: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            transactionAmount: JSON.Decimal? = nil,
            currencyId: MercadoPago.AuthorizedPayment.CurrencyId? = nil,
            payment: MercadoPago.AuthorizedPayment.Payment? = nil
        ) {
            self.id = id
            self.preapprovalId = preapprovalId
            self.status = status
            self.statusDetail = statusDetail
            self.dateCreated = dateCreated
            self.lastModified = lastModified
            self.transactionAmount = transactionAmount
            self.currencyId = currencyId
            self.payment = payment
        }
    }
}

extension MercadoPago.AuthorizedPayment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "processed": .processed
            case "recycling": .recycling
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .processed: "processed"
        case .recycling: "recycling"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MercadoPago.AuthorizedPayment.CurrencyId {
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

extension MercadoPago.AuthorizedPayment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case processed
        case recycling
        case cancelled
        case other(String)
    }
}

extension MercadoPago.AuthorizedPayment {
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

extension MercadoPago.AuthorizedPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var status: String?
        public var statusDetail: String?

        public init(id: Int64? = nil, status: String? = nil, statusDetail: String? = nil) {
            self.id = id
            self.status = status
            self.statusDetail = statusDetail
        }
    }
}
