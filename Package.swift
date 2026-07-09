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
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.3"),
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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityClipboard/2.0.3-dev-1482584/UnityClipboard.xcframework.zip",
            checksum: "882bb2c28b7edb723907730aa2e71210fdb44ca8d31626228fdd332a78b75cfd"
        )
    ]
)
