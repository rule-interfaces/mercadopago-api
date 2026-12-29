public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Account.SettlementReport {
    public struct Task: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Account.SettlementReport {
    public var task: MercadoPago.Path.V1.Account.SettlementReport.Task { .init(contract: contract) }
}
