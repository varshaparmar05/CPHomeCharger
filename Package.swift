// swift-tools-version: 5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ChargePointAtHomeSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "ChargePointAtHomeSDK",
            targets: ["ChargePointAtHomeSDK"]
        )
    ],
    dependencies: [
        .package(path: "../ChargePointUISDK"),
        .package(path: "../ChargePointHomeChargerSDK"),
        .package(path: "../ChargePointSignUpFlowSDK"),
        .package(path: "../BrandConfigurationSDK"),
        .package(path: "../ChargePointAccountsSDK")
    ],
    targets: [
        .target(
            name: "ChargePointAtHomeSDK",
            dependencies: [
                "ChargePointUISDK",
                .product(name: "ChargePointHomeChargerSDK", package: "ChargePointHomeChargerSDK"),
                .product(name: "ChargePointHomeChargerUISDK", package: "ChargePointHomeChargerSDK"),
                .product(name: "ChargePointHomeChargerCore", package: "ChargePointHomeChargerSDK"),
                .product(name: "ChargePointSignUpFlowSDK", package: "ChargePointSignUpFlowSDK"),
                .product(name: "ChargePointAccountsSDK", package: "ChargePointAccountsSDK")
            ],
            resources: [
                .process("Resources/Localization") // localization file
            ]
        )
    ]
)
