public import JSON
public import JSON_Macros

extension MercadoPago {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPaymentMethod: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: MercadoPago.OrderPaymentMethod.TypeValue
        public var token: String?
        public var installments: Int64?
        public var statementDescriptor: String?
        public var financialInstitution: String?

        public init(
            id: String,
            type: MercadoPago.OrderPaymentMethod.TypeValue,
            token: String? = nil,
            installments: Int64? = nil,
            statementDescriptor: String? = nil,
            financialInstitution: String? = nil
        ) {
            self.id = id
            self.type = type
            self.token = token
            self.installments = installments
            self.statementDescriptor = statementDescriptor
            self.financialInstitution = financialInstitution
        }
    }
}

extension MercadoPago.OrderPaymentMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit_card": .creditCard
            case "debit_card": .debitCard
            case "bank_transfer": .bankTransfer
            case "ticket": .ticket
            case "digital_wallet": .digitalWallet
            case "account_money": .accountMoney
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditCard: "credit_card"
        case .debitCard: "debit_card"
        case .bankTransfer: "bank_transfer"
        case .ticket: "ticket"
        case .digitalWallet: "digital_wallet"
        case .accountMoney: "account_money"
        case .other(let value): value
        }
    }
}

extension MercadoPago.OrderPaymentMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditCard
        case debitCard
        case bankTransfer
        case ticket
        case digitalWallet
        case accountMoney
        case other(String)
    }
}

extension MercadoPago.OrderPaymentMethod: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "type": type as Any,
                "token": token.map { _ in "hidden" } as Any,
                "installments": installments as Any,
                "statementDescriptor": statementDescriptor as Any,
                "financialInstitution": financialInstitution as Any,
            ],
            displayStyle: .struct
        )
    }
}
