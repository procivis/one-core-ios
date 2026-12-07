// swift-tools-version: 5.5
import PackageDescription

// BEGIN_CORE_SDK_CONFIG
let coreUrl = "https://onesdk.blob.core.windows.net/core-sdk/145753/ios/ProcivisOneCore.xcframework.zip"
let coreSha256 = "c8367fc5e68c4dc81268bbefe945f2874c274cf5b16a810d8b7b824789574916"
let ffiUrl = "https://onesdk.blob.core.windows.net/core-sdk/145753/ios/ProcivisOneCoreFFI.xcframework.zip"
let ffiSha256 = "efd3e6684a6f5e881b7a8a7a762d9eb1e9ae227ea9da832219d3a6c6b3013ec4"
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
