public import Coder
public import Decimal
public import IETF_RFC_3339
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var processingMode: MercadoPago.Order.ProcessingMode?
        public var captureMode: MercadoPago.Order.CaptureMode?
        public var status: MercadoPago.Order.Status?
        public var statusDetail: MercadoPago.Order.StatusDetail?
        public var externalReference: String?
        public var totalAmount: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var totalPaidAmount: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var description: String?
        public var countryCode: String?
        public var userId: Int64?
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientToken: String?
        public var payer: MercadoPago.OrderPayer?
        public var items: [MercadoPago.OrderItem]?
        public var shipment: MercadoPago.OrderShipment?
        public var transactions: MercadoPago.Order.Transactions?
        public var config: MercadoPago.OrderConfig?
        public var integrationData: JSON?

        @inline(never)
        public init(
            id: String? = nil,
            type: String? = nil,
            processingMode: MercadoPago.Order.ProcessingMode? = nil,
            captureMode: MercadoPago.Order.CaptureMode? = nil,
            status: MercadoPago.Order.Status? = nil,
            statusDetail: MercadoPago.Order.StatusDetail? = nil,
            externalReference: String? = nil,
            totalAmount: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            totalPaidAmount: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            description: String? = nil,
            countryCode: String? = nil,
            userId: Int64? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            clientToken: String? = nil,
            payer: MercadoPago.OrderPayer? = nil,
            items: [MercadoPago.OrderItem]? = nil,
            shipment: MercadoPago.OrderShipment? = nil,
            transactions: MercadoPago.Order.Transactions? = nil,
            config: MercadoPago.OrderConfig? = nil,
            integrationData: JSON? = nil
        ) {
            self.id = id
            self.type = type
            self.processingMode = processingMode
            self.captureMode = captureMode
            self.status = status
            self.statusDetail = statusDetail
            self.externalReference = externalReference
            self.totalAmount = totalAmount
            self.totalPaidAmount = totalPaidAmount
            self.description = description
            self.countryCode = countryCode
            self.userId = userId
            self.createdDate = createdDate
            self.lastUpdatedDate = lastUpdatedDate
            self.clientToken = clientToken
            self.payer = payer
            self.items = items
            self.shipment = shipment
            self.transactions = transactions
            self.config = config
            self.integrationData = integrationData
        }
    }
}

extension MercadoPago.Order.ProcessingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Order.CaptureMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            case "automatic_async": .automaticAsync
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .automaticAsync: "automatic_async"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Order.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "processed": .processed
            case "action_required": .actionRequired
            case "processing": .processing
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .processed: "processed"
        case .actionRequired: "action_required"
        case .processing: "processing"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Order.StatusDetail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "accredited": .accredited
            case "in_process": .inProcess
            case "in_review": .inReview
            case "waiting_payment": .waitingPayment
            case "waiting_capture": .waitingCapture
            case "waiting_transfer": .waitingTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .accredited: "accredited"
        case .inProcess: "in_process"
        case .inReview: "in_review"
        case .waitingPayment: "waiting_payment"
        case .waitingCapture: "waiting_capture"
        case .waitingTransfer: "waiting_transfer"
        case .other(let value): value
        }
    }
}

extension MercadoPago.Order {
    public enum ProcessingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension MercadoPago.Order {
    public enum CaptureMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case automaticAsync
        case other(String)
    }
}

extension MercadoPago.Order {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case processed
        case actionRequired
        case processing
        case canceled
        case other(String)
    }
}

extension MercadoPago.Order {
    public enum StatusDetail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case accredited
        case inProcess
        case inReview
        case waitingPayment
        case waitingCapture
        case waitingTransfer
        case other(String)
    }
}

extension MercadoPago.Order {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transactions: Hashable, Sendable, JSON.Coded {
        public var payments: [MercadoPago.OrderTransactionPayment]?

        public init(payments: [MercadoPago.OrderTransactionPayment]? = nil) {
            self.payments = payments
        }
    }
}

extension MercadoPago.Order: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "type": type as Any,
                "processingMode": processingMode as Any,
                "captureMode": captureMode as Any,
                "status": status as Any,
                "statusDetail": statusDetail as Any,
                "externalReference": externalReference as Any,
                "totalAmount": totalAmount as Any,
                "totalPaidAmount": totalPaidAmount as Any,
                "description": description as Any,
                "countryCode": countryCode as Any,
                "userId": userId as Any,
                "createdDate": createdDate as Any,
                "lastUpdatedDate": lastUpdatedDate as Any,
                "clientToken": clientToken.map { _ in "hidden" } as Any,
                "payer": payer as Any,
                "items": items as Any,
                "shipment": shipment as Any,
                "transactions": transactions as Any,
                "config": config as Any,
                "integrationData": integrationData as Any,
            ],
            displayStyle: .struct
        )
    }
}
