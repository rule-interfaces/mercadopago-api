public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Chargeback: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path.V1 {
    public func chargeback(_ id: String) -> MercadoPago.Path.V1.Chargeback { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.V1.Chargeback {
    public func get() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.V1.Chargebacks.Reply.Get { try await self.contract.v1.chargebacks.get(id: self.id) }

    public func update(files: [MercadoPagoContracts.API.V1.Chargebacks.Request.Update.Files]? = nil) async throws(MercadoPago.Failure) {
        try await self.contract.v1.chargebacks.update(id: self.id, MercadoPagoContracts.API.V1.Chargebacks.Request.Update(files: files))
    }
}
