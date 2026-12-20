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
        .library(name: "Money", targets: ["Money"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/decimal", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-4217", branch: "main"),
        .package(url: "https://github.com/rule-codes/order", branch: "main"),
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
