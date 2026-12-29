public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public struct Schedule: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public var schedule: MercadoPago.Path.V1.Account.ReleaseReport.Schedule { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Account.ReleaseReport.Schedule {
    public func create() async throws(MercadoPago.Failure) { try await self.contract.v1.account.releaseReport.schedule.create() }

    public func delete() async throws(MercadoPago.Failure) { try await self.contract.v1.account.releaseReport.schedule.delete() }
}
