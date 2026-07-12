// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MenuBarKit",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "MenuBarKit", targets: ["MenuBarKit"]),
    ],
    targets: [
        .target(name: "MenuBarKit"),
    ]
)
