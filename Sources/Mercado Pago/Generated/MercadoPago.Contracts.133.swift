public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public struct Task: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Account.ReleaseReport {
    public var task: MercadoPago.Path.V1.Account.ReleaseReport.Task { .init(contract: contract) }
}
