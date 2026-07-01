// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "UnityClipboard",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "UnityClipboard",
            targets: ["UnityClipboardWrapper"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.0"),
    ],
    targets: [
        // ========== Wrapper Target（统一管理系统依赖）==========
        .target(
            name: "UnityClipboardWrapper",
            dependencies: [
                .byName(name: "UnityClipboard"),
                .product(name: "UnityBridge", package: "UnityBridge"),
            ],
            path: "UnityClipboardWrapper",
            linkerSettings: [
                // iOS 系统框架
                .linkedFramework("UIKit"),
                
                // 系统库
            ]
        ),
        
        // ========== Binary Frameworks ==========
        .binaryTarget(
            name: "UnityClipboard",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityClipboard/1.1.0-dev-1475329/UnityClipboard.xcframework.zip",
            checksum: "971c9b176a5a3c751702e810b202301aae2910590cc78f57855406ae774bfbb5"
        )
    ]
)
