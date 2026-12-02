// swift-tools-version: 5.5
import PackageDescription

// BEGIN_CORE_SDK_CONFIG
let coreUrl = "https://onesdk.blob.core.windows.net/core-sdk/144644/ios/ProcivisOneCore.xcframework.zip"
let coreSha256 = "d389f9936641e878532a64ac48b19b2d122ce93ade63170bbdc8e9689dd50c26"
let ffiUrl = "https://onesdk.blob.core.windows.net/core-sdk/144644/ios/ProcivisOneCoreFFI.xcframework.zip"
let ffiSha256 = "0d1fda63b9ec9f5258c23f00850d875cf7c7ed57d53272930eeb20dfedd074d2"
// END_CORE_SDK_CONFIG

let package = Package(
    name: "ProcivisOneCore",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "ProcivisOneCore",
            targets: ["ProcivisOneCore", "ProcivisOneCoreFFI"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "ProcivisOneCore",
            url: coreUrl,
            checksum: coreSha256
        ),
        .binaryTarget(
            name: "ProcivisOneCoreFFI",
            url: ffiUrl,
            checksum: ffiSha256
        ),
    ]
)
