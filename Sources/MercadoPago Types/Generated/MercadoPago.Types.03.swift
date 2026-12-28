public import Coder
public import IETF_RFC_3986
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3986
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceItem: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var quantity: Int64
        public var unitPrice: JSON.Decimal
        public var id: String?
        public var description: String?
        public var pictureUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var categoryId: String?
        public var currencyId: MercadoPago.PreferenceItem.CurrencyId?

        public init(
            title: String,
            quantity: Int64,
            unitPrice: JSON.Decimal,
            id: String? = nil,
            description: String? = nil,
            pictureUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            categoryId: String? = nil,
            currencyId: MercadoPago.PreferenceItem.CurrencyId? = nil
        ) {
            self.title = title
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.id = id
            self.description = description
            self.pictureUrl = pictureUrl
            self.categoryId = categoryId
            self.currencyId = currencyId
        }
    }
}

extension MercadoPago.PreferenceItem.CurrencyId {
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

extension MercadoPago.PreferenceItem {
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
