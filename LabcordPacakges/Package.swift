// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "labcord-package-swift",
    platforms: [.iOS(.v27), .watchOS(.v26)],
    products: [
        .library(
            name: "LabcordDesignSystem",
            targets: ["LabcordDesignSystem"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "LabcordDesignSystem",
            resources: [.process("Resources")]
        ),
        .testTarget(
            name: "LabcordDesignSystemTests",
            dependencies: ["LabcordDesignSystem"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
