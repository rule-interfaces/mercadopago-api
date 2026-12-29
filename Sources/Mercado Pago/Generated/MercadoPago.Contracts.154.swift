public import Coder
public import Email
public import JSON
public import Mercado_Pago_Types

extension MercadoPago.Path.V1 {
    public struct Customer: Sendable {
        package let contract: MercadoPagoContracts.API
        package let customerId: String
    }
}

extension MercadoPago.Path.V1 {
    public func customer(_ customerId: String) -> MercadoPago.Path.V1.Customer { .init(contract: contract, customerId: customerId) }
}

extension MercadoPago.Path.V1.Customer {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Customer { try await self.contract.v1.customers.get(customerId: self.customerId) }

    public func update(
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        phone: MercadoPago.Phone? = nil,
        identification: MercadoPago.Identification? = nil,
        address: MercadoPago.Address? = nil,
        description: String? = nil,
        metadata: JSON? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Customer {
        try await self.contract.v1.customers.update(
            customerId: self.customerId,
            MercadoPagoContracts.API.V1.Customers.Request.Update(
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

    public func delete() async throws(MercadoPago.Failure) -> MercadoPago.Customer { try await self.contract.v1.customers.delete(customerId: self.customerId) }
}
