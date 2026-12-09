// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Pocket",
    platforms: [.iOS(.v17)],
    products: [.library(name: "Pocket", targets: ["Pocket"])],
    targets: [
        .target(name: "Pocket", path: "Sources/Pocket")
    ]
)
