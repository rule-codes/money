// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "money",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Money", targets: ["Money"]),
        .library(name: "Money CLDR", targets: ["Money CLDR"]),
        .library(name: "Money JSON", targets: ["Money JSON"]),
    ],
    traits: [
        .trait(name: "CLDR", description: "Money CLDR, which formats Money in a locale's currency pattern and takes unicode-cldr"),
        .trait(name: "JSON", description: "Money JSON, which codes Money as JSON and takes json"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(url: "https://github.com/rule-codes/decimal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-4217", branch: "main"),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: [.trait(name: "ISO_4217", condition: .when(traits: ["JSON"]))]),
        .package(url: "https://github.com/rule-codes/order", branch: "main"),
        .package(url: "https://github.com/rule-codes/unicode-cldr", branch: "main"),
    ],
    targets: [
        .target(
            name: "Money",
            dependencies: [
                .product(name: "Decimal", package: "decimal"),
                .product(name: "ISO 4217", package: "iso-4217"),
                .product(name: "Order", package: "order"),
            ],
            path: "Sources/Money"
        ),
        .target(
            name: "Money CLDR",
            dependencies: [
                .target(name: "Money"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["CLDR"])),
                .product(name: "Decimal", package: "decimal", condition: .when(traits: ["CLDR"])),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["CLDR"])),
                .product(name: "ISO 4217", package: "iso-4217", condition: .when(traits: ["CLDR"])),
                .product(name: "Unicode CLDR", package: "unicode-cldr", condition: .when(traits: ["CLDR"])),
            ],
            path: "Sources/Money CLDR"
        ),
        .target(
            name: "Money JSON",
            dependencies: [
                .target(name: "Money"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["JSON"])),
                .product(name: "Decimal", package: "decimal", condition: .when(traits: ["JSON"])),
                .product(name: "ISO 4217", package: "iso-4217", condition: .when(traits: ["JSON"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["JSON"])),
                .product(name: "JSON ISO 4217", package: "json", condition: .when(traits: ["JSON"])),
            ],
            path: "Sources/Money JSON"
        ),
        .testTarget(
            name: "Money CLDR Tests",
            dependencies: [
                .target(name: "Money"),
                .target(name: "Money CLDR"),
                .product(name: "Decimal", package: "decimal", condition: .when(traits: ["CLDR"])),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["CLDR"])),
                .product(name: "ISO 4217", package: "iso-4217", condition: .when(traits: ["CLDR"])),
            ],
            path: "Tests/Money CLDR Tests"
        ),
        .testTarget(
            name: "Money JSON Tests",
            dependencies: [
                .target(name: "Money"),
                .target(name: "Money JSON"),
                .product(name: "Decimal", package: "decimal", condition: .when(traits: ["JSON"])),
                .product(name: "ISO 4217", package: "iso-4217", condition: .when(traits: ["JSON"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["JSON"])),
            ],
            path: "Tests/Money JSON Tests"
        ),
        .testTarget(
            name: "Money Tests",
            dependencies: [
                .target(name: "Money"),
                .product(name: "Decimal", package: "decimal"),
                .product(name: "ISO 4217", package: "iso-4217"),
                .product(name: "Order", package: "order"),
            ],
            path: "Tests/Money Tests"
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
