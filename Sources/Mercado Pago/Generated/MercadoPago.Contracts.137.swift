public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public struct Item: Sendable {
        package let contract: MercadoPagoContracts.API
        package let fileName: String
    }
}

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public func callAsFunction(_ fileName: String) -> MercadoPago.Path.V1.Account.ReleaseReport.Item { .init(contract: contract, fileName: fileName) }
}

extension MercadoPago.Path.V1.Account.ReleaseReport.Item {
    public func get() async throws(MercadoPago.Failure) -> String { try await self.contract.v1.account.releaseReport.get(fileName: self.fileName) }
}
