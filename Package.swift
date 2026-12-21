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
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-UnityAds-SPM/releases/download/1.1.3/AdMixerMediationUnityAds1.1.3.xcframework.zip",
            checksum: "fdd649652e26bcb327a6ca2a759f38ccf21b6960d6e1e865ce6040b4fa3647cc"
        )
    ]
)
