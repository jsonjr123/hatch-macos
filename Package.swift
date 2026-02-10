// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "HatchApp",
    platforms: [
        .macOS(.v14)
    ],
    targets: [
        .executableTarget(
            name: "HatchApp",
            dependencies: [],
            path: "Sources/HatchApp",
            resources: [
                .process("../../Resources")
            ]
        )
    ]
)
