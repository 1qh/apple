// swift-tools-version: 6.4
import PackageDescription

let strictSwiftSettings: [SwiftSetting] = [
    .enableExperimentalFeature("StrictConcurrency"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("InternalImportsByDefault"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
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
