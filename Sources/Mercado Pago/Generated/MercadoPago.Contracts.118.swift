public import Coder
public import Decimal
public import IETF_RFC_3339
public import IETF_RFC_9562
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
        totalAmount: Coder::Coder.Text<Decimal::Decimal.Format128>,
        payer: MercadoPago.OrderPayer,
        xIdempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        processingMode: MercadoPagoContracts.API.V1.Orders.Request.Create.ProcessingMode? = nil,
        captureMode: MercadoPagoContracts.API.V1.Orders.Request.Create.CaptureMode? = nil,
        externalReference: String? = nil,
        description: String? = nil,
        transactions: MercadoPago.OrderTransactions? = nil,
        config: MercadoPago.OrderConfig? = nil,
        items: [MercadoPago.OrderItem]? = nil,
        shipment: MercadoPago.OrderShipment? = nil,
        additionalInfo: MercadoPagoContracts.API.V1.Orders.Request.Create.AdditionalInfo? = nil,
        integrationData: MercadoPagoContracts.API.V1.Orders.Request.Create.IntegrationData? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Order {
        try await self.contract.v1.orders.create(
            MercadoPagoContracts.API.V1.Orders.Request.CreateHeaders(xIdempotencyKey: xIdempotencyKey),
            MercadoPagoContracts.API.V1.Orders.Request.Create(
                totalAmount: totalAmount,
                payer: payer,
                processingMode: processingMode,
                captureMode: captureMode,
                externalReference: externalReference,
                description: description,
                transactions: transactions,
                config: config,
                items: items,
                shipment: shipment,
                additionalInfo: additionalInfo,
                integrationData: integrationData
            )
        )
    }
}
