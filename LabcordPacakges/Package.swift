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
        .library(
            name: "LabcordKit",
            targets: ["LabcordShared"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/pointfreeco/swift-composable-architecture",
            from: "1.26.2"
        )
    ],
    targets: [
        .target(
            name: "LabcordDesignSystem",
            dependencies: ["LabcordShared"],
            exclude: ["Components/Icon/IconGenerator.swift"],
            resources: [.process("Resources")],
            plugins: [.plugin(name: "IconGenPlugin")]
        ),
        .testTarget(
            name: "LabcordDesignSystemTests",
            dependencies: ["LabcordDesignSystem"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .target(
            name: "LabcordShared",
            dependencies: [
                .product(name: "ComposableArchitecture", package: "swift-composable-architecture")
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency")
            ]
        ),
        .executableTarget(
            name: "IconGenerator",
            path: "Sources/LabcordDesignSystem/Components/Icon",
            exclude: ["Icon.swift"],
            sources: ["IconGenerator.swift"]
        ),
        .plugin(
            name: "IconGenPlugin",
            capability: .buildTool(),
            dependencies: ["IconGenerator"]
        )
    ]
)
