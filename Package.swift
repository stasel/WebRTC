// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "WebRTC",
    platforms: [.iOS(.v10), .macOS("13.0"), .tvOS("17.0")],
    products: [
        .library(
            name: "WebRTC",
            targets: ["WebRTC"]),
    ],
    dependencies: [ ],
    targets: [
        .binaryTarget(
            name: "WebRTC",
            url: "https://github.com/stasel/WebRTC/releases/download/159.0.0/WebRTC-M159.xcframework.zip",
            checksum: "34c3be7fbb40818e1f56215d58998811771692c8324d4583a1237ecc6fbaffa7"
        ),
    ]
)
