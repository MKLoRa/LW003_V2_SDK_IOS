// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKLoRaWAN-B",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(name: "MKLoRaWAN-BSDK", targets: ["MKLoRaWAN-BSDK"]),
        .library(name: "MKLoRaWAN-B", targets: ["MKLoRaWAN-B"]),
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.19"),
        .package(url: "https://github.com/ccgus/fmdb.git", from: "2.7.0"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.17"),
        .package(url: "https://github.com/nordicsemi/IOS-DFU-Library.git", from: "4.17.0"),
    ],
    targets: [
        .target(
            name: "MKLoRaWAN-BSDK",
            dependencies: ["MKBaseBleModule"],
            path: "MKLoRaWAN-B/Classes/SDK",
            publicHeadersPath: ".",
            linkerSettings: [.linkedFramework("CoreBluetooth")]
        ),
        .target(
            name: "MKLoRaWAN-B",
            dependencies: [
                "MKLoRaWAN-BSDK",
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                .product(name: "FMDB", package: "fmdb"),
                .product(name: "NordicDFU", package: "ios-dfu-library"),
            ],
            path: "MKLoRaWAN-B",
            exclude: ["Classes/SDK"],
            sources: ["Classes"],
            resources: [.process("Assets")],
            publicHeadersPath: "Classes/PublicHeaders",
            cSettings: [
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/ConnectModule"),
                .headerSearchPath("Classes/DatabaseManager"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/Functions/AboutPage/Controller"),
                .headerSearchPath("Classes/Functions/AdvertiserPage/Controller"),
                .headerSearchPath("Classes/Functions/AdvertiserPage/Model"),
                .headerSearchPath("Classes/Functions/DevicePage/Controller"),
                .headerSearchPath("Classes/Functions/DevicePage/Model"),
                .headerSearchPath("Classes/Functions/DevicePage/View"),
                .headerSearchPath("Classes/Functions/FilterCondition/Controller"),
                .headerSearchPath("Classes/Functions/FilterCondition/Model"),
                .headerSearchPath("Classes/Functions/FilterOptions/Controller"),
                .headerSearchPath("Classes/Functions/FilterOptions/Model"),
                .headerSearchPath("Classes/Functions/FilterOptions/View"),
                .headerSearchPath("Classes/Functions/LoRaPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaPage/Model"),
                .headerSearchPath("Classes/Functions/LoRaSettingPage/Controller"),
                .headerSearchPath("Classes/Functions/LoRaSettingPage/Model"),
                .headerSearchPath("Classes/Functions/MulticastGroup/Controller"),
                .headerSearchPath("Classes/Functions/MulticastGroup/Model"),
                .headerSearchPath("Classes/Functions/NetworkCheck/Controller"),
                .headerSearchPath("Classes/Functions/NetworkCheck/Model"),
                .headerSearchPath("Classes/Functions/PayloadPage/Controller"),
                .headerSearchPath("Classes/Functions/PayloadPage/Model"),
                .headerSearchPath("Classes/Functions/PayloadPage/View"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/ScannerPage/Controller"),
                .headerSearchPath("Classes/Functions/ScannerPage/Model"),
                .headerSearchPath("Classes/Functions/ScannerPage/View"),
                .headerSearchPath("Classes/Functions/SettingPage/Controller"),
                .headerSearchPath("Classes/Functions/SettingPage/Model"),
                .headerSearchPath("Classes/Functions/SettingPage/View"),
                .headerSearchPath("Classes/Functions/SynDataPage/Controller"),
                .headerSearchPath("Classes/Functions/SynDataPage/Parser"),
                .headerSearchPath("Classes/Functions/SynDataPage/View"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
                .headerSearchPath("Classes/Functions/UpdatePage/Controller"),
                .headerSearchPath("Classes/Functions/UpdatePage/Model"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
