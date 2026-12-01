// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorIbeacon",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorIbeacon",
            targets: ["CapacitorIbeaconPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorIbeaconPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorIbeaconPlugin"),
        .testTarget(
            name: "CapacitorIbeaconPluginTests",
            dependencies: ["CapacitorIbeaconPlugin"],
            path: "ios/Tests/CapacitorIbeaconPluginTests")
    ]
)
