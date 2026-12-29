public import Mercado_Pago_Types

extension MercadoPago.Path.Instore.Qr.Seller {
    public struct Collectors: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Instore.Qr.Seller {
    public var collectors: MercadoPago.Path.Instore.Qr.Seller.Collectors { .init(contract: contract) }
}
