public import Coder
public import IETF_RFC_3339
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.SettlementReport {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Account.SettlementReport {
    public var search: MercadoPago.Path.V1.Account.SettlementReport.Search { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Account.SettlementReport.Search {
    public func list(
        beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.ReportListResult {
        try await self.contract.v1.account.settlementReport.search.list(MercadoPagoContracts.API.V1.Account.SettlementReport.Search.Request.ListQuery(beginDate: beginDate, endDate: endDate))
    }
}
