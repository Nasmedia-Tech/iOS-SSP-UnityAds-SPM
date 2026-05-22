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
        .package(
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-Mediation-SPM.git",
            from: "2.3.0"
        )
    ],
    targets: [
        .target(
            name: "iOS_SSP_UnityAds_SPM",
            dependencies: [
                "AdMixerMediationUnityAdsBinary",
                "UnityAds",
                .product(name: "AdMixerMediation",
                         package: "ios-ssp-mediation-spm")
            ],
            path: "Sources/iOS-SSP-UnityAds-SPM"
        ),
        .binaryTarget(
            name: "AdMixerMediationUnityAdsBinary",
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-UnityAds-SPM/releases/download/1.0.7/AdMixerMediationUnityAds1.0.7.xcframework.zip",
            checksum: "1cb181efa6ad8166bd990a142d6973151f747d54ac7a7028c270dafb52b29854"
        ),
        .binaryTarget(
            name: "UnityAds",
            url:
                "https://github.com/Unity-Technologies/unity-ads-ios/releases/download/4.16.4/UnityAds.zip",
            checksum: "1cb181efa6ad8166bd990a142d6973151f747d54ac7a7028c270dafb52b29854"
        )
    ]
)
