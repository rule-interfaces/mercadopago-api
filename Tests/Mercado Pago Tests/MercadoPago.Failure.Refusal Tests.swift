import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import IETF_RFC_9110_Additional_Status_Codes
import Mercado_Pago
import Testing

@Suite struct `MercadoPago.Failure.Refusal Tests` {}

extension `MercadoPago.Failure.Refusal Tests` {
    static func read(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String, headers: IETF.RFC.`9110`.Message.Headers = []) throws -> MercadoPago.Failure {
        var response = HTTP.Router.Response(status: status, headers: headers, content: body.utf8.map(Byte.init(bitPattern:)))
        return try MercadoPago.Failure.refusal.parse(&response)
    }

    @Test
    func `a refusal gives the error, the message and the causes`() throws {
        let body =
            #"{"status":400,"error":"bad_request","message":"The access token is invalid","cause":[{"code":2001,"description":"Invalid access token","data":null}]}"#

        #expect(
            try Self.read(.badRequest, body)
                == .refused(
                    .badRequest,
                    .init(error: "bad_request", message: "The access token is invalid", causes: [.init(code: "2001", description: "Invalid access token")])
                )
        )
    }

    @Test
    func `a refusal of the orders gives its errors as causes`() throws {
        let failure = try Self.read(.badRequest, #"{"errors":[{"code":"empty_required_header","message":"A header is missing"}]}"#)

        #expect(failure == .refused(.badRequest, .init(causes: [.init(code: "empty_required_header", description: "A header is missing")])))
    }

    @Test
    func `too many requests are a refusal of their own, with the seconds to wait`() throws {
        let headers: IETF.RFC.`9110`.Message.Headers = [HTTP.Field(name: .retryAfter, value: .init(unchecked: "30"))]
        let failure = try Self.read(.tooManyRequests, #"{"status":429,"error":"too_many_requests"}"#, headers: headers)

        #expect(failure == .limited(seconds: 30, .init(error: "too_many_requests")))
        #expect(try Self.read(.tooManyRequests, "") == .limited(seconds: nil, .init()))
    }

    @Test
    func `a refusal without JSON keeps its status`() throws {
        #expect(try Self.read(.badGateway, "<html>") == .refused(.badGateway, .init()))
    }

    @Test(
        arguments: [
            .refused(.forbidden, .init(error: "forbidden", message: "No", causes: [.init(code: "1", description: "a")])),
            .limited(seconds: 7, .init(message: "Wait")),
        ] as [MercadoPago.Failure]
    )
    func `a refusal is written as it is read`(failure: MercadoPago.Failure) throws {
        var response = HTTP.Router.Response(status: .ok)
        try MercadoPago.Failure.refusal.serialize(failure, into: &response)

        #expect(try MercadoPago.Failure.refusal.parse(&response) == failure)
    }
}
