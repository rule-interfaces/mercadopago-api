public import Coder
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Payment: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: Int64
    }
}

extension MercadoPago.Path.V1 {
    public func payment(_ id: Int64) -> MercadoPago.Path.V1.Payment { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.V1.Payment {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Payment { try await self.contract.v1.payments.get(id: self.id) }

    public func update(
        capture: Bool? = nil,
        status: String? = nil,
        transactionAmount: JSON.Decimal? = nil,
        dateOfExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Payment {
        try await self.contract.v1.payments.update(
            id: self.id,
            MercadoPagoContracts.API.V1.Payments.Request.Update(capture: capture, status: status, transactionAmount: transactionAmount, dateOfExpiration: dateOfExpiration)
        )
    }
}
