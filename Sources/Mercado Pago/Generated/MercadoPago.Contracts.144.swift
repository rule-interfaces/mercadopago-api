public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.SettlementReport {
    public struct TaskStep: Sendable {
        package let contract: MercadoPagoContracts.API
        package let taskId: String
    }
}

extension MercadoPago.Path.V1.Account.SettlementReport {
    public func task(_ taskId: String) -> MercadoPago.Path.V1.Account.SettlementReport.TaskStep { .init(contract: contract, taskId: taskId) }
}

extension MercadoPago.Path.V1.Account.SettlementReport.TaskStep {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.ReportTask { try await self.contract.v1.account.settlementReport.task.get(taskId: self.taskId) }
}
