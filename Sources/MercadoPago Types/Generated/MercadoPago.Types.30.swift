public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportConfig: Hashable, Sendable, JSON.Coded {
        public var columns: [MercadoPago.ReportConfig.Columns]?
        public var fileNamePrefix: String?
        public var frequency: MercadoPago.ReportConfig.Frequency?
        public var sftpInfo: MercadoPago.ReportConfig.SftpInfo?
        public var separator: String?
        public var displayTimezone: String?
        public var notificationEmailList: [Coder::Coder.Text<Email::Email.Address>]?

        public init(
            columns: [MercadoPago.ReportConfig.Columns]? = nil,
            fileNamePrefix: String? = nil,
            frequency: MercadoPago.ReportConfig.Frequency? = nil,
            sftpInfo: MercadoPago.ReportConfig.SftpInfo? = nil,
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

extension MercadoPago.ReportConfig.Frequency.TypeValue {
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

extension MercadoPago.ReportConfig.Frequency {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension MercadoPago.ReportConfig {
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

extension MercadoPago.ReportConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Frequency: Hashable, Sendable, JSON.Coded {
        public var hour: Int64?
        public var type: MercadoPago.ReportConfig.Frequency.TypeValue?

        public init(hour: Int64? = nil, type: MercadoPago.ReportConfig.Frequency.TypeValue? = nil) {
            self.hour = hour
            self.type = type
        }
    }
}

extension MercadoPago.ReportConfig {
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
