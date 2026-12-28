public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferencePaymentMethods: Hashable, Sendable, JSON.Coded {
        public var excludedPaymentMethods: [MercadoPago.PreferencePaymentMethods.ExcludedPaymentMethods]?
        public var excludedPaymentTypes: [MercadoPago.PreferencePaymentMethods.ExcludedPaymentTypes]?
        public var installments: Int64?
        public var defaultInstallments: Int64?

        public init(
            excludedPaymentMethods: [MercadoPago.PreferencePaymentMethods.ExcludedPaymentMethods]? = nil,
            excludedPaymentTypes: [MercadoPago.PreferencePaymentMethods.ExcludedPaymentTypes]? = nil,
            installments: Int64? = nil,
            defaultInstallments: Int64? = nil
        ) {
            self.excludedPaymentMethods = excludedPaymentMethods
            self.excludedPaymentTypes = excludedPaymentTypes
            self.installments = installments
            self.defaultInstallments = defaultInstallments
        }
    }
}

extension MercadoPago.PreferencePaymentMethods {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExcludedPaymentMethods: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension MercadoPago.PreferencePaymentMethods {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExcludedPaymentTypes: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
