// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ecma-376",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ECMA 376", targets: ["ECMA 376"]),
        .library(name: "ECMA 376 Wordprocessing", targets: ["ECMA 376 Wordprocessing"]),
        .library(name: "ECMA 376 Spreadsheet", targets: ["ECMA 376 Spreadsheet"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ecma", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-21320-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-xml", branch: "main"),
    ],
    targets: [
        .target(
            name: "ECMA 376",
            dependencies: [
                .product(name: "ECMA", package: "ecma"),
                .product(name: "Byte", package: "byte"),
                .product(name: "ISO 21320-1", package: "iso-21320-1"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "W3C XML", package: "w3c-xml"),
            ]
        ),
        .target(
            name: "ECMA 376 Wordprocessing",
            dependencies: [
                .target(name: "ECMA 376"),
                .product(name: "W3C XML", package: "w3c-xml"),
            ]
        ),
        .target(
            name: "ECMA 376 Spreadsheet",
            dependencies: [
                .target(name: "ECMA 376"),
                .product(name: "W3C XML", package: "w3c-xml"),
            ]
        ),
        .testTarget(
            name: "ECMA 376 Tests",
            dependencies: [
                .target(name: "ECMA 376"),
                .product(name: "Byte", package: "byte"),
                .product(name: "ISO 21320-1", package: "iso-21320-1"),
            ]
        ),
        .testTarget(
            name: "ECMA 376 Wordprocessing Tests",
            dependencies: [
                .target(name: "ECMA 376"),
                .target(name: "ECMA 376 Wordprocessing"),
                .product(name: "Byte", package: "byte"),
                .product(name: "ISO 21320-1", package: "iso-21320-1"),
            ]
        ),
        .testTarget(
            name: "ECMA 376 Spreadsheet Tests",
            dependencies: [
                .target(name: "ECMA 376"),
                .target(name: "ECMA 376 Spreadsheet"),
                .product(name: "Byte", package: "byte"),
                .product(name: "ISO 21320-1", package: "iso-21320-1"),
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
