// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DarockFoundation",
    products: [
        .library(name: "DarockFoundation", targets: ["DarockFoundation", "_DarockFoundationDependenciesWrapper"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire", from: "5.10.2"),
        .package(url: "https://github.com/SwiftyJSON/SwiftyJSON", from: "5.0.2"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .binaryTarget(name: "DarockFoundation", url: "https://github.com/darock-studio/darockfoundation/releases/download/1.0.6/DarockFoundation.xcframework.zip", checksum: "b0681cf03066f1c9a15b5e5fb5e003e6b924f36f35eaedf879362be5ea24254f"),
        .target(name: "_DarockFoundationDependenciesWrapper", dependencies: [
            .product(name: "Alamofire", package: "Alamofire"),
            "SwiftyJSON"
        ])
    ]
)
