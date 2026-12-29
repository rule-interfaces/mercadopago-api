public import Coder
public import Email
public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Customers {
    public struct Search: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1.Customers {
    public var search: MercadoPago.Path.V1.Customers.Search { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Customers.Search {
    public func list(email: Coder::Coder.Text<Email::Email.Address>? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(MercadoPago.Failure) -> MercadoPago.CustomerSearchResult {
        try await self.contract.v1.customers.search.list(MercadoPagoContracts.API.V1.Customers.Search.Request.ListQuery(email: email, limit: limit, offset: offset))
    }
}
