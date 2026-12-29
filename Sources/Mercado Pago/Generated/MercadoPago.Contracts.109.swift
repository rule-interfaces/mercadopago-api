public import Mercado_Pago_Types

extension MercadoPago {
    public struct Path: Sendable {
        package let contract: MercadoPagoContracts.API

        public init(_ api: MercadoPagoContracts.API) { contract = api }
    }
}
