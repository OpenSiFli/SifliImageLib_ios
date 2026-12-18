// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SifliImageLib",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15)
    ],
    products: [
        .library(
            name: "SifliImageLib",
            targets: ["SifliImageLib"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/OpenSiFli/SifliOCore.git",
            .upToNextMajor(from: "2.2.8")
        )
    ],
    targets: [
        .binaryTarget(
            name: "SifliImageLib",
            path: "Sources/SifliImageLib/SifliImageLib.xcframework"
        )
    ]
)
