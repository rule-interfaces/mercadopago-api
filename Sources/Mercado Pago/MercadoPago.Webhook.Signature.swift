import Byte
import IETF_RFC_2104
import IETF_RFC_4648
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
        guard let code = IETF.RFC.`4648`.Base16.decode(v1, prefix: .rejected) else { return false }
        let bytes = code.map(\.bitPattern)
        let asSent = Self.hmac(of: id, request: request, ts: ts, secret: secret).verify(bytes.span)
        let inLowercase = Self.hmac(of: id.lowercased(), request: request, ts: ts, secret: secret).verify(bytes.span)
        return asSent || inLowercase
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
        let signed = "id:\(id);request-id:\(request);ts:\(ts);"
        hmac.update(signed.utf8.span)
        return hmac
    }
}

extension MercadoPago.Webhook.Signature: LosslessStringConvertible {
    public init?(_ description: String) {
        var values: [String: String] = [:]
        let trimmed = { (text: Substring) in String(text.filter { $0 != " " && $0 != "\t" }) }
        for part in description.split(separator: ",") {
            guard let equals = part.firstIndex(of: "=") else { continue }
            let name = trimmed(part[..<equals]).lowercased()
            guard name == "ts" || name == "v1" else { continue }
            guard values[name] == nil else { return nil }
            values[name] = trimmed(part[part.index(after: equals)...])
        }
        guard let ts = values["ts"], let v1 = values["v1"], !ts.isEmpty, !v1.isEmpty else { return nil }
        self.init(ts: ts, v1: v1)
    }

    public var description: String { "ts=\(ts),v1=\(v1)" }
}
