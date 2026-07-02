// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "Router",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "Router",
            targets: ["Router"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/plajdo/refactor.git", .upToNextMajor(from: "3.0.0")),
        .package(url: "https://github.com/apple/swift-collections.git", .upToNextMajor(from: "1.1.3")),
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "600.0.0" ..< "603.0.2"),
        .package(url: "https://github.com/pointfreeco/swift-case-paths.git", .upToNextMajor(from: "1.7.2")),
        .package(url: "https://github.com/pointfreeco/swift-macro-testing.git", from: "0.6.4")
    ],
    targets: [
        .target(
            name: "Router",
            dependencies: [
                .target(name: "RouterMacros"),
                .product(name: "Reactor", package: "refactor"),
                .product(name: "Collections", package: "swift-collections"),
                .product(name: "CasePaths", package: "swift-case-paths"),
                .product(name: "CasePathsCore", package: "swift-case-paths")
            ],
            swiftSettings: [
                .swiftLanguageMode(.v6),
                .enableUpcomingFeature("BodyMacros"),
                .enableExperimentalFeature("BodyMacros")
            ]
        ),
        .macro(
            name: "RouterMacros",
            dependencies: [
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax")
            ],
            swiftSettings: [
                .swiftLanguageMode(.v6)
            ]
        ),
        .testTarget(
            name: "RouterTests",
            dependencies: [
                .target(name: "Router"),
                .product(name: "MacroTesting", package: "swift-macro-testing")
            ],
            path: "./Tests"
        )
    ]
)

