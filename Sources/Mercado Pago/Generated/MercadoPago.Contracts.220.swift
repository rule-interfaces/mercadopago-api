public import Coder
public import IETF_RFC_3986
public import Mercado_Pago_Types

extension MercadoPago.Path {
    public struct Pos: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path {
    public var pos: MercadoPago.Path.Pos { .init(contract: contract) }
}

extension MercadoPago.Path.Pos {
    public func list(
        externalId: String? = nil,
        externalStoreId: String? = nil,
        storeId: String? = nil,
        category: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Pos.Reply.List {
        try await self.contract.pos.list(MercadoPagoContracts.API.Pos.Request.ListQuery(externalId: externalId, externalStoreId: externalStoreId, storeId: storeId, category: category))
    }

    public func create(
        name: String,
        storeId: String,
        externalId: String? = nil,
        externalStoreId: String? = nil,
        category: Int64? = nil,
        fixedAmount: Bool? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.POS {
        try await self.contract.pos.create(
            MercadoPagoContracts.API.Pos.Request.Create(name: name, storeId: storeId, externalId: externalId, externalStoreId: externalStoreId, category: category, fixedAmount: fixedAmount, url: url)
        )
    }
}
