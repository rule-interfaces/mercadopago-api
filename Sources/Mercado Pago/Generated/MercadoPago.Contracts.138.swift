public import Coder
public import IETF_RFC_3339
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account {
    public struct SettlementReport: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Account {
    public var settlementReport: MercadoPago.Path.V1.Account.SettlementReport { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Account.SettlementReport {
    public func list() async throws(MercadoPago.Failure) -> MercadoPago.ReportListResult { try await self.contract.v1.account.settlementReport.listSettlementReport() }

    public func create(beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) async throws(MercadoPago.Failure) -> MercadoPago.ReportTask {
        try await self.contract.v1.account.settlementReport.create(MercadoPagoContracts.API.V1.Account.SettlementReport.Request.Create(beginDate: beginDate, endDate: endDate))
    }
}
