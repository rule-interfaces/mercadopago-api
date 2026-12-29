public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public struct List: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public var list: MercadoPago.Path.V1.Account.ReleaseReport.List { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Account.ReleaseReport.List {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.ReportListResult { try await self.contract.v1.account.releaseReport.list.get() }
}
