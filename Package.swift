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
        .package(url: "https://github.com/facephi-clienters/FPhiMBWidgetiOS-framework.git", .exactItem("6.13.1")),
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
            url: "https://facephicorp.jfrog.io/artifactory/spm-dev-fphi/WIDGET/Selphid/FPhiSelphIDWidgetiOSLight/1.42.1/FPhiSelphIDWidgetiOSLight.zip",
            checksum: "a289b0268814f2eacbd1c86188f784bb7b991d7959bd313e36ce474d6e5b57ab")
    ]
)
