import IETF_RFC_2104
public import IETF_RFC_9110
import NIST_FIPS_180
public import Time

extension MercadoPago.Webhook {
    @frozen public struct Signature: Hashable, Sendable {
        public let ts: String
        public let v1: String

        public init(ts: String, v1: String) {
            self.ts = ts
            self.v1 = v1
        }
    }
}

extension MercadoPago.Webhook.Signature {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-signature") }

    public init(of id: String, request: String, ts: String, secret: MercadoPago.Webhook.Secret) {
        self.init(ts: ts, v1: Self.hmac(of: id, request: request, ts: ts, secret: secret).finalize().hex)
    }

    public static func moment(
        of header: String?,
        id: String,
        request: String,
        secret: MercadoPago.Webhook.Secret
    ) throws(MercadoPago.Webhook.Signature.Error) -> Time.Instant {
        guard let signature = header.flatMap({ Self($0) }), let moment = signature.moment else { throw .missing }
        guard signature.signs(id, request: request, secret: secret) else { throw .mismatch }
        return moment
    }

    public func signs(_ id: String, request: String, secret: MercadoPago.Webhook.Secret) -> Bool {
        guard let code = NIST.FIPS.`180`.Digest(hex: v1) else { return false }
        if Self.hmac(of: id, request: request, ts: ts, secret: secret).finalize() == code { return true }
        let lowercase = id.lowercased()
        return lowercase != id && Self.hmac(of: lowercase, request: request, ts: ts, secret: secret).finalize() == code
    }

    public var moment: Time.Instant? {
        guard ts.utf8.allSatisfy({ $0 >= 0x30 && $0 <= 0x39 }), let number = Int64(ts) else { return nil }
        guard ts.utf8.count > 10 else { return Time.Instant(secondsSinceUnixEpoch: number) }
        do throws(Time.Instant.Error) {
            return try Time.Instant(secondsSinceUnixEpoch: number / 1000, nanosecondFraction: Int32(number % 1000) * 1_000_000)
        } catch {
            return nil
        }
    }

    private static func hmac(
        of id: String,
        request: String,
        ts: String,
        secret: MercadoPago.Webhook.Secret
    ) -> IETF.RFC.`2104`.HMAC.SHA256 {
        var hmac = IETF.RFC.`2104`.HMAC.SHA256(key: secret.text.utf8.span)
        hmac.update("id:".utf8.span)
        hmac.update(id.utf8.span)
        hmac.update(";request-id:".utf8.span)
        hmac.update(request.utf8.span)
        hmac.update(";ts:".utf8.span)
        hmac.update(ts.utf8.span)
        hmac.update(";".utf8.span)
        return hmac
    }
}

extension MercadoPago.Webhook.Signature: LosslessStringConvertible {
    public init?(_ description: String) {
        var ts: String?
        var v1: String?
        var rest = description[...]
        while !rest.isEmpty {
            let part = rest.prefix { $0 != "," }
            rest = rest[part.endIndex...].dropFirst()
            guard let equals = part.firstIndex(of: "=") else { continue }
            let value = Self.trimmed(part[part.index(after: equals)...])
            switch Self.trimmed(part[..<equals]) {
            case "ts":
                guard ts == nil else { return nil }
                ts = String(value)

            case "v1":
                guard v1 == nil else { return nil }
                v1 = String(value)

            default: continue
            }
        }
        guard let ts, let v1, !ts.isEmpty, !v1.isEmpty else { return nil }
        self.init(ts: ts, v1: v1)
    }

    private static func trimmed(_ text: Substring) -> Substring {
        var text = text.drop { $0 == " " }
        while text.last == " " { text.removeLast() }
        return text
    }

    public var description: String {
        var text = "ts="
        text.reserveCapacity(7 + ts.utf8.count + v1.utf8.count)
        text += ts
        text += ",v1="
        text += v1
        return text
    }
}
