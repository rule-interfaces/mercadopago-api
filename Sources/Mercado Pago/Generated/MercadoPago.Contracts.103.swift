public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mercado_Pago_Types

extension MercadoPagoContracts.API.PostPurchase.V1.Claims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            var download: MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Download { get }
            func create(
                claimId: Int64,
                _ request: MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Request.Create
            ) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Reply.Create
            func get(claimId: Int64, fileName: String) async throws(MercadoPago.Failure) -> MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Reply.Get
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments: HTTP.Interface {}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "post-purchase/v1/claims"
        \.claimId
        "attachments"
        HTTP.Body.multipart(MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Request.Create.self)
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "post-purchase/v1/claims"
        \.claimId
        "attachments"
        \.fileName
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments {
    public enum Request {}
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments {
    public enum Reply {}
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var fileName: String?

        public init(fileId: String? = nil, fileName: String? = nil) {
            self.fileId = fileId
            self.fileName = fileName
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var fileName: String?
        public var fileId: String?
        public var contentType: String?

        public init(fileName: String? = nil, fileId: String? = nil, contentType: String? = nil) {
            self.fileName = fileName
            self.fileId = fileId
            self.contentType = contentType
        }
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension MercadoPagoContracts.API.PostPurchase.V1.Claims.Attachments.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
