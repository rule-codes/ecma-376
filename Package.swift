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
        .library(name: "ECMA 376", targets: ["ECMA 376"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ecma-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "ECMA 376",
            dependencies: [
                .product(name: "ECMA", package: "ecma-publications")
            ]
        ),
        .testTarget(
            name: "ECMA 376 Tests",
            dependencies: [.target(name: "ECMA 376")]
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
