public import Coder
public import IETF_RFC_3339
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Orders: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var orders: MercadoPago.Path.V1.Orders { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Orders {
    public func list(
        beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        externalReference: String? = nil,
        type: String? = nil,
        status: MercadoPagoContracts.API.V1.Orders.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.OrderSearchResult {
        try await self.contract.v1.orders.list(
            MercadoPagoContracts.API.V1.Orders.Request.ListQuery(beginDate: beginDate, endDate: endDate, externalReference: externalReference, type: type, status: status, limit: limit, offset: offset)
        )
    }

    public func create(
        _ headers: MercadoPagoContracts.API.V1.Orders.Request.CreateHeaders,
        _ request: MercadoPagoContracts.API.V1.Orders.Request.Create
    ) async throws(MercadoPago.Failure) -> MercadoPago.Order {
        try await self.contract.v1.orders.create(headers, request)
    }
}
