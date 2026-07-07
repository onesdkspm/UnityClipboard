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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityClipboard/2.0.2/UnityClipboard.xcframework.zip",
            checksum: "57131657f73f31197a257286b8a30347c676de1364ad20a1e0867386b113facf"
        )
    ]
)
