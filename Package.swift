// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ReerJSONBenchmark",
    platforms: [
        .macOS(.v15),
        .iOS(.v18),
        .tvOS(.v18)
    ],
    products: [
        .library(
            name: "ReerJSONBenchmark",
            targets: ["ReerJSONBenchmark"]),
    ],
    dependencies: [
        .package(url: "https://github.com/reers/ReerJSON.git", branch: "main"),
        .package(url: "https://github.com/tutu-studio/PopJSON.git", from: "1.5.0"),
        .package(url: "https://github.com/ibireme/yyjson.git", from: "0.13.0"),
        .package(url: "https://github.com/michaeleisel/ZippyJSON.git", from: "1.2.15"),
        .package(url: "https://github.com/orlandos-nl/IkigaJSON.git", from: "2.3.2"),
        .package(url: "https://github.com/nixzhu/Ananda.git", from: "1.2.0"),
        .package(url: "https://github.com/nixzhu/AnandaMacros.git", from: "1.2.0"),
        .package(url: "https://github.com/SwiftyJSON/SwiftyJSON.git", from: "5.0.0"),
        .package(url: "https://github.com/google/swift-benchmark", from: "0.1.0")
    ],
    targets: [
        .executableTarget(
            name: "EncoderBench",
            dependencies: ["ReerJSONBenchmark"],
            path: "Sources/EncoderBench"
        ),
        .executableTarget(
            name: "DecoderBench",
            dependencies: ["ReerJSONBenchmark"],
            path: "Sources/DecoderBench"
        ),

        .target(
            name: "SwiftYYJSON",
            dependencies: [
                .product(name: "yyjson", package: "yyjson"),
            ],
            path: "Sources/SwiftYYJSON",
            exclude: ["LICENSE.md"],
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]
        ),

        .target(
            name: "ReerJSONBenchmark",
            dependencies: [
                .product(name: "ReerJSON", package: "ReerJSON"),
                .product(name: "PopJSON", package: "PopJSON"),
                "SwiftYYJSON",
                .product(name: "ZippyJSON", package: "ZippyJSON"),
                .product(name: "IkigaJSON", package: "IkigaJSON"),
                .product(name: "Ananda", package: "Ananda"),
                .product(name: "AnandaMacros", package: "AnandaMacros"),
                .product(name: "SwiftyJSON", package: "SwiftyJSON"),
                .product(name: "Benchmark", package: "swift-benchmark"),
            ],
            path: "Sources/ReerJSONBenchmark",
            resources: [
                .copy("github_events.json"),
                .copy("twitter.json"),
                .copy("apache_builds.json"),
                .copy("canada.json"),
                .copy("random.json"),
            ]
        ),
    ]
)
