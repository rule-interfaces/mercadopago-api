public import Coder
public import IETF_RFC_3986
public import Mercado_Pago_Types

extension MercadoPago.Path.Instore {
    public struct Integrator: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.Instore {
    public var integrator: MercadoPago.Path.Instore.Integrator { .init(contract: contract) }
}

extension MercadoPago.Path.Instore.Integrator {
    public func get() async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.Instore.Integrator.Reply.Get { try await self.contract.instore.integrator.get() }

    public func update(callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, notificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) async throws(MercadoPago.Failure) {
        try await self.contract.instore.integrator.update(MercadoPagoContracts.API.Instore.Integrator.Request.Update(callbackUrl: callbackUrl, notificationUrl: notificationUrl))
    }
}
