// swift-tools-version: 5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "FPhiSelphIDWidgetiOSLight",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "FPhiSelphIDWidgetiOSLight",
            targets: ["FPhiSelphIDWidgetiOSLight"]),
    ],
    dependencies: [
        .package(url: "https://github.com/facephi-clienters/SDK-ZipZap-SPM.git", from: "1.0.0"),
        // EST-1618: BlinkID framework follows publish channel (facephi for DEV).
        .package(url: "https://github.com/facephi/FPhiMBWidgetiOS-framework.git", .exactItem("6.13.1")),
    ],
    targets: [
        .target(
            name: "FPhiSelphIDWidgetiOSLight",
            dependencies: [
                "FPhiSelphIDWidgetiOS",
                .product(name: "FPhiZipZap", package: "SDK-ZipZap-SPM"),
                .product(name: "FPhiMBWidgetiOS", package: "FPhiMBWidgetiOS-framework")
            ],
            resources: [.copy("fphi-selphid-widget-resources-selphid-1.0.zip")]),
        .binaryTarget(
            name: "FPhiSelphIDWidgetiOS",
            url: "https://facephicorp.jfrog.io/artifactory/spm-pro-fphi/WIDGET/Selphid/FPhiSelphIDWidgetiOSLight/1.42.0/FPhiSelphIDWidgetiOSLight.zip",
            checksum: "12575c6ec8207eba57de1d4487ba471df2865bd3c9158213638f719329487c6e")
    ]
)
