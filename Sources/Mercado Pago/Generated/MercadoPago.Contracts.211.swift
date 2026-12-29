public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Orders {
    public struct Qr: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Instore.Orders {
    public var qr: MercadoPago.Path.Instore.Orders.Qr { .init(contract: contract) }
}
