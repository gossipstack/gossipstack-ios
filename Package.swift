// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GossipStack",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "GossipStack", targets: ["GossipStack"]),
    ],
    targets: [
        .binaryTarget(
            name: "GossipStack",
            url: "https://github.com/gossipstack/gossipstack-ios/releases/download/2.0.1/GossipStack.xcframework.zip",
            checksum: "3f45caa764990ef2f34dd4d4abc2f7db959a80af56f250926aaef64ddcc75ea5"
        ),
    ]
)
