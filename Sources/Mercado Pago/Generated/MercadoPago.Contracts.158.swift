public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Customer {
    public struct Address: Sendable {
        package let contract: MercadoPagoContracts.API
        package let customerId: String
        package let addressId: String
    }
}

extension MercadoPago.Path.V1.Customer {
    public func address(_ addressId: String) -> MercadoPago.Path.V1.Customer.Address { .init(contract: contract, customerId: customerId, addressId: addressId) }
}

extension MercadoPago.Path.V1.Customer.Address {
    public func get() async throws(MercadoPago.Failure) -> MercadoPago.Address { try await self.contract.v1.customers.addresses.get(customerId: self.customerId, addressId: self.addressId) }

    public func update(
        zipCode: String? = nil,
        streetName: String? = nil,
        streetNumber: String? = nil,
        city: String? = nil,
        state: String? = nil,
        country: String? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Address {
        try await self.contract.v1.customers.addresses.update(
            customerId: self.customerId,
            addressId: self.addressId,
            MercadoPagoContracts.API.V1.Customers.Addresses.Request.Update(zipCode: zipCode, streetName: streetName, streetNumber: streetNumber, city: city, state: state, country: country)
        )
    }

    public func delete() async throws(MercadoPago.Failure) { try await self.contract.v1.customers.addresses.delete(customerId: self.customerId, addressId: self.addressId) }
}
