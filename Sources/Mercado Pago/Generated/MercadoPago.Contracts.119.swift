public import Coder
public import Email
public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Customers: Sendable {
        package let contract: MercadoPagoContracts.API
    }
}

extension MercadoPago.Path.V1 {
    public var customers: MercadoPago.Path.V1.Customers { .init(contract: contract) }
}

extension MercadoPago.Path.V1.Customers {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        phone: MercadoPago.Phone? = nil,
        identification: MercadoPago.Identification? = nil,
        address: MercadoPago.Address? = nil,
        description: String? = nil,
        metadata: JSON? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Customer {
        try await self.contract.v1.customers.create(
            MercadoPagoContracts.API.V1.Customers.Request.Create(
                email: email,
                firstName: firstName,
                lastName: lastName,
                phone: phone,
                identification: identification,
                address: address,
                description: description,
                metadata: metadata
            )
        )
    }
}
