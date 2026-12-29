public import Coder
public import IETF_RFC_3986
public import Mercado_Pago_Types

extension MercadoPago.Path.Pos {
    public struct Item: Sendable {
        package let contract: MercadoPagoContracts.API
        package let id: String
    }
}

extension MercadoPago.Path.Pos {
    public func callAsFunction(_ id: String) -> MercadoPago.Path.Pos.Item { .init(contract: contract, id: id) }
}

extension MercadoPago.Path.Pos.Item {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.POS { try await self.contract.pos.get(id: self.id) }

    public func update(
        name: String,
        storeId: String,
        externalId: String? = nil,
        externalStoreId: String? = nil,
        category: Int64? = nil,
        fixedAmount: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.POS {
        try await self.contract.pos.update(
            id: self.id,
            MercadoPagoContracts.API.Pos.Request.Update(name: name, storeId: storeId, externalId: externalId, externalStoreId: externalStoreId, category: category, fixedAmount: fixedAmount, url: url)
        )
    }

    public func delete() async throws(MercadoPago.Failure) { try await self.contract.pos.delete(id: self.id) }
}
