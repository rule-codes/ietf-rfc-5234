// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-5234",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "IETF RFC 5234",
            targets: ["IETF RFC 5234"]
        ),
        .library(
            name: "IETF RFC 5234 Case Sensitivity",
            targets: ["IETF RFC 5234 Case Sensitivity"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 5234",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 5234 Tests",
            dependencies: [
                .target(name: "IETF RFC 5234"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .target(
            name: "IETF RFC 5234 Case Sensitivity",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .target(name: "IETF RFC 5234"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "ASCII", package: "ascii"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 5234 Case Sensitivity Tests",
            dependencies: [
                .target(name: "IETF RFC 5234"),
                .target(name: "IETF RFC 5234 Case Sensitivity"),
                .product(name: "Byte", package: "byte"),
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
