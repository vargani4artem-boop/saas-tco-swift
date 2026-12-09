// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SaasTcoSwift",
    platforms: [
        .macOS(.v13),
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "SaasTcoSwift",
            targets: ["SaasTcoSwift"]
        )
    ],
    targets: [
        .target(
            name: "SaasTcoSwift"
        ),
        .testTarget(
            name: "SaasTcoSwiftTests",
            dependencies: ["SaasTcoSwift"]
        )
    ]
)
