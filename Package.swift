// swift-tools-version: 6.4
import PackageDescription

let strictSwiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("ImmutableWeakCaptures"),
    .enableUpcomingFeature("InferIsolatedConformances"),
    .enableUpcomingFeature("InternalImportsByDefault"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .strictMemorySafety(),
    .treatAllWarnings(as: .error),
]

let package = Package(
    name: "Apple",
    platforms: [
        .iOS("27.0"),
        .macOS("27.0"),
    ],
    products: [
        .library(
            name: "Apple",
            targets: ["Apple"],
        ),
    ],
    targets: [
        .target(
            name: "Apple",
            swiftSettings: strictSwiftSettings,
        ),
        .testTarget(
            name: "AppleTests",
            dependencies: ["Apple"],
            swiftSettings: strictSwiftSettings,
        ),
    ],
)
