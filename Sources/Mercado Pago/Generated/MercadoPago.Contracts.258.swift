public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.User {
    public struct Pos: Sendable {
        package let contract: MercadoPagoContracts.API
        package let userId: Int64
    }
}

extension MercadoPago.Path.User {
    public var pos: MercadoPago.Path.User.Pos { .init(contract: contract, userId: userId) }
}

extension MercadoPago.Path.User.Pos {
    public func list() async throws(MercadoPago.Failure) -> JSON { try await self.contract.users.pos.list(userId: self.userId) }
}
