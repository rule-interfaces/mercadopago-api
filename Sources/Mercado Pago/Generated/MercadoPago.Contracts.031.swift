public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.V1.Account.SettlementReport {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get() async throws(MercadoPago.Failure) -> MercadoPago.ReportConfig
            func create(_ request: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create) async throws(MercadoPago.Failure) -> MercadoPago.ReportConfig
            func update(_ request: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update) async throws(MercadoPago.Failure) -> MercadoPago.ReportConfig
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config: HTTP.Interface {}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account/settlement_report/config"
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account/settlement_report/config"
        HTTP.Body.json(MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/account/settlement_report/config"
        HTTP.Body.json(MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.self)
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config {
    public enum Request {}
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var columns: [MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Columns]?
        public var fileNamePrefix: String?
        public var frequency: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Frequency?
        public var sftpInfo: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.SftpInfo?
        public var separator: String?
        public var displayTimezone: String?
        public var notificationEmailList: [Coder::Coder.Text<Email::Email.Address>]?

        public init(
            columns: [MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Columns]? = nil,
            fileNamePrefix: String? = nil,
            frequency: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Frequency? = nil,
            sftpInfo: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.SftpInfo? = nil,
            separator: String? = nil,
            displayTimezone: String? = nil,
            notificationEmailList: [Coder::Coder.Text<Email::Email.Address>]? = nil
        ) {
            self.columns = columns
            self.fileNamePrefix = fileNamePrefix
            self.frequency = frequency
            self.sftpInfo = sftpInfo
            self.separator = separator
            self.displayTimezone = displayTimezone
            self.notificationEmailList = notificationEmailList
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var columns: [MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Columns]?
        public var fileNamePrefix: String?
        public var frequency: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Frequency?
        public var sftpInfo: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.SftpInfo?
        public var separator: String?
        public var displayTimezone: String?
        public var notificationEmailList: [Coder::Coder.Text<Email::Email.Address>]?

        public init(
            columns: [MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Columns]? = nil,
            fileNamePrefix: String? = nil,
            frequency: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Frequency? = nil,
            sftpInfo: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.SftpInfo? = nil,
            separator: String? = nil,
            displayTimezone: String? = nil,
            notificationEmailList: [Coder::Coder.Text<Email::Email.Address>]? = nil
        ) {
            self.columns = columns
            self.fileNamePrefix = fileNamePrefix
            self.frequency = frequency
            self.sftpInfo = sftpInfo
            self.separator = separator
            self.displayTimezone = displayTimezone
            self.notificationEmailList = notificationEmailList
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Frequency.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Frequency {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var alias: String?

        public init(key: String? = nil, alias: String? = nil) {
            self.key = key
            self.alias = alias
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Frequency: Hashable, Sendable, JSON.Coded {
        public var hour: Int64?
        public var type: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Frequency.TypeValue?

        public init(hour: Int64? = nil, type: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Frequency.TypeValue? = nil) {
            self.hour = hour
            self.type = type
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SftpInfo: Hashable, Sendable, JSON.Coded {
        public var server: String?
        public var port: Int64?
        public var username: String?
        public var remoteDir: String?

        public init(server: String? = nil, port: Int64? = nil, username: String? = nil, remoteDir: String? = nil) {
            self.server = server
            self.port = port
            self.username = username
            self.remoteDir = remoteDir
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Frequency.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Frequency {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var alias: String?

        public init(key: String? = nil, alias: String? = nil) {
            self.key = key
            self.alias = alias
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Frequency: Hashable, Sendable, JSON.Coded {
        public var hour: Int64?
        public var type: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Frequency.TypeValue?

        public init(hour: Int64? = nil, type: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Frequency.TypeValue? = nil) {
            self.hour = hour
            self.type = type
        }
    }
}

extension MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SftpInfo: Hashable, Sendable, JSON.Coded {
        public var server: String?
        public var port: Int64?
        public var username: String?
        public var remoteDir: String?

        public init(server: String? = nil, port: Int64? = nil, username: String? = nil, remoteDir: String? = nil) {
            self.server = server
            self.port = port
            self.username = username
            self.remoteDir = remoteDir
        }
    }
}
