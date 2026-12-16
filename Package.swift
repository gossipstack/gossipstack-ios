// swift-tools-version: 6.0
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
            url: "https://github.com/gossipstack/gossipstack-ios/releases/download/2.0.2/GossipStack.xcframework.zip",
            checksum: "db857ef486dd2e8ff97e2eea418dd7e1f0c0b82e76cc3552c6c008c97b4071aa"
        ),
    ]
)
