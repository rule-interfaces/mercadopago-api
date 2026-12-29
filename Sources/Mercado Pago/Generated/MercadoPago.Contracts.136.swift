public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public struct TaskStep: Sendable {
        package let contract: MercadoPagoContracts.API
        package let taskId: String
    }
}

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public func task(_ taskId: String) -> MercadoPago.Path.V1.Account.ReleaseReport.TaskStep { .init(contract: contract, taskId: taskId) }
}

extension MercadoPago.Path.V1.Account.ReleaseReport.TaskStep {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.ReportTask { try await self.contract.v1.account.releaseReport.task.get(taskId: self.taskId) }
}
