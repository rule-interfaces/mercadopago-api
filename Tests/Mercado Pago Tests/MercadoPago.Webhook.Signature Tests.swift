import Mercado_Pago
import Testing
import Time

@Suite struct `MercadoPago.Webhook.Signature Tests` {}

extension `MercadoPago.Webhook.Signature Tests` {
    static let secret = MercadoPago.Webhook.Secret("webhook-secret")
    static let header = "ts=1704908010500,v1=96da968bfec710a9092131905706474617a453f7e31b1e9b1412e8964e912fb4"

    static func moment(_ header: String?, id: String = "1234567890", request: String = "req-1") throws(MercadoPago.Webhook.Signature.Error) -> Time.Instant {
        try MercadoPago.Webhook.Signature.moment(of: header, id: id, request: request, secret: Self.secret)
    }

    @Test
    func `a signature that Mercado Pago's rule gives is taken, and gives its time in milliseconds`() throws {
        #expect(try Self.moment(Self.header) == Time.Instant(secondsSinceUnixEpoch: 1_704_908_010, nanosecondFraction: 500_000_000))
    }

    @Test(arguments: ["01JG28GRB9NYTG6VVS3R5N58YT", "01jg28grb9nytg6vvs3r5n58yt"])
    func `an id with letters is signed in lowercase, and a time of ten digits is in seconds`(id: String) throws {
        let header = "ts=1704908010, v1=6fca778f0927a71a4bba2b828a42ec04e9d8a277bc00e87c657f1aa3c3757636"

        #expect(try Self.moment(header, id: id) == Time.Instant(secondsSinceUnixEpoch: 1_704_908_010))
    }

    @Test
    func `another id, request, time, code or secret is refused`() {
        let mismatch = MercadoPago.Webhook.Signature.Error.mismatch
        #expect(throws: mismatch) { try Self.moment(Self.header, id: "1234567891") }
        #expect(throws: mismatch) { try Self.moment(Self.header, request: "req-2") }
        #expect(throws: mismatch) { try Self.moment(Self.header.replacing("500,", with: "501,")) }
        #expect(throws: mismatch) { try Self.moment(Self.header.replacing("v1=96", with: "v1=97")) }
        #expect(throws: mismatch) { try Self.moment("ts=1704908010500,v1=not-hex") }
        #expect(throws: mismatch) {
            try MercadoPago.Webhook.Signature.moment(of: Self.header, id: "1234567890", request: "req-1", secret: .init("other"))
        }
    }

    @Test(arguments: [nil, "", "ts=1704908010", "v1=96da", "ts=soon,v1=96da", "ts=1,ts=2,v1=96da"] as [String?])
    func `a header without a time and a code is missing`(header: String?) {
        #expect(throws: MercadoPago.Webhook.Signature.Error.missing) { try Self.moment(header) }
    }

    @Test
    func `a signature that is made is one that is taken`() throws {
        let signature = MercadoPago.Webhook.Signature(of: "1234567890", request: "req-1", ts: "1704908010500", secret: Self.secret)

        #expect(signature.description == Self.header)
        #expect(signature.signs("1234567890", request: "req-1", secret: Self.secret))
    }

    @Test
    func `a notification is read with the id that is signed`() throws {
        let text = #"{"id":12345678,"type":"payment","action":"payment.updated","api_version":"v1","data":{"id":"1234567890"}}"#
        let notification = try MercadoPago.WebhookNotification.coder.parse(text)

        #expect(notification.type == .payment)
        #expect(notification.data.id == "1234567890")
    }

    @Test
    func `the signature is read from its own header`() {
        #expect(MercadoPago.Webhook.Signature.field.description == "x-signature")
    }

    @Test
    func `neither the access token nor the webhook secret is shown when printed or reflected`() {
        let token = MercadoPago.Token("APP_USR-token")

        #expect([Swift::String(describing: token), Swift::String(reflecting: token)] == ["hidden", "hidden"])
        #expect([Swift::String(describing: Self.secret), Swift::String(reflecting: Self.secret)] == ["hidden", "hidden"])
        #expect(Mirror(reflecting: token).children.isEmpty)
        #expect(Mirror(reflecting: Self.secret).children.isEmpty)
    }
}
