public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.SettlementReport {
    public struct Item: Sendable {
        package let contract: MercadoPagoContracts.API
        package let fileName: String
    }
}

extension MercadoPago.Path.V1.Account.SettlementReport {
    public func callAsFunction(_ fileName: String) -> MercadoPago.Path.V1.Account.SettlementReport.Item { .init(contract: contract, fileName: fileName) }
}

extension MercadoPago.Path.V1.Account.SettlementReport.Item {
    public func get() async throws(MercadoPago.Failure) -> String { try await self.contract.v1.account.settlementReport.get(fileName: self.fileName) }
}
