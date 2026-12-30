// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "AdMixerMediationUnityAds",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "AdMixerMediationUnityAds",
            targets: ["iOS_SSP_UnityAds_SPM"]
        ),
    ],
    dependencies: [
        // Unity Ads SDK
        .package(
            url: "https://github.com/Unity-Technologies/Unity-Ads-Swift-Package",
            "4.16.5"..<"4.23.0"
        ),
        // SSP AdMixerMediation SDK
        .package(
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-Mediation-SPM.git",
            from: "2.4.2"
        )
    ],
    targets: [
        .target(
            name: "iOS_SSP_UnityAds_SPM",
            dependencies: [
                "AdMixerMediationUnityAdsBinary",
                .product(name: "UnityAds",
                         package: "unity-ads-swift-package"),
                .product(name: "AdMixerMediation",
                         package: "ios-ssp-mediation-spm")
            ],
            path: "Sources/iOS-SSP-UnityAds-SPM"
        ),
        .binaryTarget(
            name: "AdMixerMediationUnityAdsBinary",
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-UnityAds-SPM/releases/download/1.2.0/AdMixerMediationUnityAds1.2.0.xcframework.zip",
            checksum: "04a926054bbf0fd984f4a4c24564b2d82834b9e15fda868dcb78d2e86eeccc16"
        )
    ]
)
