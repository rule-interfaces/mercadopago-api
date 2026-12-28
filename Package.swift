// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "mercadopago-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Mercado Pago", targets: ["Mercado Pago"]),
        .library(name: "Mercado Pago HTTP Client", targets: ["Mercado Pago HTTP Client"]),
        .library(name: "Mercado Pago Test Support", targets: ["Mercado Pago Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Mercado Pago HTTP Client: the access token, the sign-in and the signed payouts, over http-client"),
        .trait(name: "Generator", description: "Mercado Pago Generator: writes the Generated folders from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Multipart"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Decimal", "IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_9562", "Macros"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Decimal", "IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_9562", "Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/clock", branch: "main"),
        .package(url: "https://github.com/rule-codes/decimal", branch: "main"),
        .package(url: "https://github.com/rule-codes/email", branch: "main", traits: ["Form", "JSON"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2104", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6749", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8032", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9207", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main"),
        .package(url: "https://github.com/rule-codes/nist-fips-180", branch: "main"),
        .package(url: "https://github.com/rule-codes/oauth", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
    ],
    targets: [
        .target(
            name: "MercadoPago Types",
            dependencies: [
                .product(name: "Decimal", package: "decimal"),
                .product(name: "Email", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON Decimal", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9110 Additional Status Codes", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Mercado Pago",
            dependencies: [
                .target(name: "MercadoPago Types"),
                .product(name: "Decimal", package: "decimal"),
                .product(name: "Email", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON Decimal", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Email Form", package: "email"),
                .product(name: "Form Decimal", package: "form"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "IETF RFC 2104", package: "ietf-rfc-2104"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "NIST FIPS 180", package: "nist-fips-180"),
                .product(name: "Time", package: "time"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
            ]
        ),
        .target(
            name: "Mercado Pago HTTP Client",
            dependencies: [
                .target(name: "Mercado Pago"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 8032", package: "ietf-rfc-8032", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Router", package: "http-router", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Clock Concurrency", package: "clock", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6749", package: "ietf-rfc-6749", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9207", package: "ietf-rfc-9207", condition: .when(traits: ["HTTPClient"])),
                .product(name: "OAuth", package: "oauth", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Mercado Pago Test Support",
            dependencies: [
                .target(name: "Mercado Pago")
            ]
        ),
        .executableTarget(
            name: "Mercado Pago Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Mercado Pago Tests",
            dependencies: [
                .target(name: "Mercado Pago"),
                .target(name: "Mercado Pago HTTP Client"),
                .target(name: "Mercado Pago Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9110 Additional Status Codes", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Decimal", package: "decimal"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON Decimal", package: "json"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 8032", package: "ietf-rfc-8032", condition: .when(traits: ["HTTPClient"])),
                .product(name: "OAuth", package: "oauth", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Clock Concurrency", package: "clock", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6749", package: "ietf-rfc-6749", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Time", package: "time"),
            ]
        ),
        .testTarget(
            name: "Mercado Pago Test Support Tests",
            dependencies: [
                .target(name: "Mercado Pago"),
                .target(name: "Mercado Pago Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
