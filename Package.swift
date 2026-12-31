// swift-tools-version:5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "glsdk",
    platforms: [
        .macOS(.v12),
        .iOS(.v13),
    ],
    products: [
        .library(name: "GreenlightSDK", targets: ["glsdkFFI", "GreenlightSDK"]),
    ],
    targets: [
        .binaryTarget(name: "glsdkFFI", url: "https://github.com/Blockstream/gl-sdk-swift/releases/download/gl-sdk-v0.5.2/glsdkFFI.xcframework.zip", checksum: "18744de8fb77270e0e02f77e7a3f1fe0173833d6e734809665faf178c574485e"),
        .target(name: "GreenlightSDK", dependencies: ["glsdkFFI"]),
    ]
)
