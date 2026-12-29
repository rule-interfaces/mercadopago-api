import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import IETF_RFC_9110_Additional_Status_Codes
import JSON

extension MercadoPago.Failure {
    @frozen public struct Refusal: Hashable, Sendable {
        public init() {}
    }
}

extension MercadoPago.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = MercadoPago.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> MercadoPago.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var json: JSON?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                json = try JSON.coder.parse(content.span)
            } catch {
                json = nil
            }
        }
        input.content = nil
        let explanation = MercadoPago.Failure.Explanation(json?.value)
        guard input.status == .tooManyRequests else { return .refused(input.status, explanation) }
        return .limited(seconds: input.headers[.retryAfter].first.flatMap { Int64($0.text) }, explanation)
    }

    public func serialize(_ output: MercadoPago.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        let explanation: MercadoPago.Failure.Explanation
        switch output {
        case .refused(let status, let given):
            buffer.status = status
            explanation = given

        case .limited(let seconds, let given):
            buffer.status = .tooManyRequests
            if let seconds { buffer.headers.append(HTTP.Field(name: .retryAfter, value: .init(unchecked: String(seconds)))) }
            explanation = given

        case .unreachable, .unreadable: throw .unprintable
        }
        guard !explanation.isEmpty else {
            buffer.content = nil
            return
        }
        buffer.content = JSON.Encode.encode(explanation.value).map(Byte.init(bitPattern:))
    }
}
