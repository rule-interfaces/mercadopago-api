public import Coder
public import Email
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.SettlementReport {
    public struct Config: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Account.SettlementReport {
    public var config: MercadoPago.Path.V1.Account.SettlementReport.Config { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Account.SettlementReport.Config {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.ReportConfig { try await self.contract.v1.account.settlementReport.config.get() }

    public func create(
        columns: [MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Columns]? = nil,
        fileNamePrefix: String? = nil,
        frequency: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.Frequency? = nil,
        sftpInfo: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create.SftpInfo? = nil,
        separator: String? = nil,
        displayTimezone: String? = nil,
        notificationEmailList: [Coder::Coder.Text<Email::Email.Address>]? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.ReportConfig {
        try await self.contract.v1.account.settlementReport.config.create(
            MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Create(
                columns: columns,
                fileNamePrefix: fileNamePrefix,
                frequency: frequency,
                sftpInfo: sftpInfo,
                separator: separator,
                displayTimezone: displayTimezone,
                notificationEmailList: notificationEmailList
            )
        )
    }

    public func update(
        columns: [MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Columns]? = nil,
        fileNamePrefix: String? = nil,
        frequency: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.Frequency? = nil,
        sftpInfo: MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update.SftpInfo? = nil,
        separator: String? = nil,
        displayTimezone: String? = nil,
        notificationEmailList: [Coder::Coder.Text<Email::Email.Address>]? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.ReportConfig {
        try await self.contract.v1.account.settlementReport.config.update(
            MercadoPagoContracts.API.V1.Account.SettlementReport.Config.Request.Update(
                columns: columns,
                fileNamePrefix: fileNamePrefix,
                frequency: frequency,
                sftpInfo: sftpInfo,
                separator: separator,
                displayTimezone: displayTimezone,
                notificationEmailList: notificationEmailList
            )
        )
    }
}
