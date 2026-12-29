public import Mercado_Pago_Types

extension MercadoPago.Path.V1.Customer {
    public struct Addresses: Sendable {
        package let contract: MercadoPagoContracts.API
        package let customerId: String
    }
}

extension MercadoPago.Path.V1.Customer {
    public var addresses: MercadoPago.Path.V1.Customer.Addresses { .init(contract: contract, customerId: customerId) }
}

extension MercadoPago.Path.V1.Customer.Addresses {
    public func list() async throws(MercadoPago.Failure) -> [MercadoPago.Address] { try await self.contract.v1.customers.addresses.list(customerId: self.customerId) }

    public func create(
        zipCode: String? = nil,
        streetName: String? = nil,
        streetNumber: String? = nil,
        city: String? = nil,
        state: String? = nil,
        country: String? = nil
    ) async throws(MercadoPago.Failure) -> MercadoPago.Address {
        try await self.contract.v1.customers.addresses.create(
            customerId: self.customerId,
            MercadoPagoContracts.API.V1.Customers.Addresses.Request.Create(zipCode: zipCode, streetName: streetName, streetNumber: streetNumber, city: city, state: state, country: country)
        )
    }
}
