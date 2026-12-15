// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import ReerJSON
import PopJSON
import SwiftYYJSON
import ZippyJSON
import IkigaJSON
import Ananda
import AnandaMacros
import SwiftyJSON

// 使用 swift-benchmark 进行基准测试
#if canImport(Benchmark)
import Benchmark

// MARK: - Swift Benchmark 实现

public func setupBenchmarks() {
    // GitHub Events 基准测试
    benchmark("GitHub Events - Foundation JSONDecoder") {
        let decoder = Foundation.JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode([Event].self, from: githubEventsJSONData)
    }
    
    benchmark("GitHub Events - ReerJSON") {
        let decoder = ReerJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode([Event].self, from: githubEventsJSONData)
    }

    benchmark("GitHub Events - PopJSON") {
        var decoder = PopJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode([Event].self, from: githubEventsJSONData)
    }

    benchmark("GitHub Events - YYJSON") {
        var decoder = YYJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode([Event].self, from: githubEventsJSONData)
    }
    
    benchmark("GitHub Events - ZippyJSON") {
        let decoder = ZippyJSON.ZippyJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode([Event].self, from: githubEventsJSONData)
    }
    
    benchmark("GitHub Events - IkigaJSON") {
        var decoder = IkigaJSON.IkigaJSONDecoder()
        decoder.settings.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode([Event].self, from: githubEventsJSONData)
    }
    
    benchmark("GitHub Events - Ananda") {
        _ = AnandaGitHub.Model.decode(from: githubEventsJSONData)
    }
    
    benchmark("GitHub Events - SwiftyJSON") {
        _ = try! SwiftyJSONGitHub.Model(json: SwiftyJSON.JSON(data: githubEventsJSONData))
    }
    
    // Twitter 基准测试
    benchmark("Twitter - Foundation JSONDecoder") {
        let decoder = Foundation.JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(Twitter.self, from: twitterJSONData)
    }
    
    benchmark("Twitter - ReerJSON") {
        let decoder = ReerJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(Twitter.self, from: twitterJSONData)
    }

    benchmark("Twitter - PopJSON") {
        var decoder = PopJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(Twitter.self, from: twitterJSONData)
    }

    benchmark("Twitter - YYJSON") {
        var decoder = YYJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(Twitter.self, from: twitterJSONData)
    }
    
    benchmark("Twitter - ZippyJSON") {
        let decoder = ZippyJSON.ZippyJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(Twitter.self, from: twitterJSONData)
    }
    
    benchmark("Twitter - IkigaJSON") {
        var decoder = IkigaJSON.IkigaJSONDecoder()
        decoder.settings.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(Twitter.self, from: twitterJSONData)
    }
    
    benchmark("Twitter - Ananda") {
        _ = AnandaTwitter.Model.decode(from: twitterJSONData)
    }
    
    benchmark("Twitter - SwiftyJSON") {
        _ = try! SwiftyJSONTwitter.Model(json: SwiftyJSON.JSON(data: twitterJSONData))
    }
    
    // Apache Builds 基准测试
    benchmark("Apache Builds - Foundation JSONDecoder") {
        let decoder = Foundation.JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(ApacheBuilds.self, from: apacheBuildsJSONData)
    }
    
    benchmark("Apache Builds - ReerJSON") {
        let decoder = ReerJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(ApacheBuilds.self, from: apacheBuildsJSONData)
    }

    benchmark("Apache Builds - PopJSON") {
        var decoder = PopJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(ApacheBuilds.self, from: apacheBuildsJSONData)
    }

    benchmark("Apache Builds - YYJSON") {
        var decoder = YYJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(ApacheBuilds.self, from: apacheBuildsJSONData)
    }
    
    benchmark("Apache Builds - ZippyJSON") {
        let decoder = ZippyJSON.ZippyJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(ApacheBuilds.self, from: apacheBuildsJSONData)
    }
    
    benchmark("Apache Builds - IkigaJSON") {
        var decoder = IkigaJSON.IkigaJSONDecoder()
        decoder.settings.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(ApacheBuilds.self, from: apacheBuildsJSONData)
    }
    
    benchmark("Apache Builds - Ananda") {
        _ = AnandaApache.Model.decode(from: apacheBuildsJSONData)
    }
    
    benchmark("Apache Builds - SwiftyJSON") {
        _ = try! SwiftyJSONApache.Model(json: SwiftyJSON.JSON(data: apacheBuildsJSONData))
    }
    
    // Canada Geography 基准测试
    benchmark("Canada Geography - Foundation JSONDecoder") {
        let decoder = Foundation.JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(canada.self, from: canadaJSONData)
    }
    
    benchmark("Canada Geography - ReerJSON") {
        let decoder = ReerJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(canada.self, from: canadaJSONData)
    }

    benchmark("Canada Geography - PopJSON") {
        var decoder = PopJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(canada.self, from: canadaJSONData)
    }

    benchmark("Canada Geography - YYJSON") {
        var decoder = YYJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(canada.self, from: canadaJSONData)
    }
    
    benchmark("Canada Geography - ZippyJSON") {
        let decoder = ZippyJSON.ZippyJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(canada.self, from: canadaJSONData)
    }
    
    benchmark("Canada Geography - IkigaJSON") {
        var decoder = IkigaJSON.IkigaJSONDecoder()
        decoder.settings.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(canada.self, from: canadaJSONData)
    }
    
    benchmark("Canada Geography - Ananda") {
        _ = AnandaCanada.Model.decode(from: canadaJSONData)
    }
    
    benchmark("Canada Geography - SwiftyJSON") {
        _ = try! SwiftyJSONCanada.Model(json: SwiftyJSON.JSON(data: canadaJSONData))
    }
    
    // Random Data 基准测试
    benchmark("Random Data - Foundation JSONDecoder") {
        let decoder = Foundation.JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(random.self, from: randomJSONData)
    }
    
    benchmark("Random Data - ReerJSON") {
        let decoder = ReerJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(random.self, from: randomJSONData)
    }

    benchmark("Random Data - PopJSON") {
        var decoder = PopJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(random.self, from: randomJSONData)
    }

    benchmark("Random Data - YYJSON") {
        var decoder = YYJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(random.self, from: randomJSONData)
    }
    
    benchmark("Random Data - ZippyJSON") {
        let decoder = ZippyJSON.ZippyJSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(random.self, from: randomJSONData)
    }
    
    benchmark("Random Data - IkigaJSON") {
        var decoder = IkigaJSON.IkigaJSONDecoder()
        decoder.settings.dateDecodingStrategy = .iso8601
        _ = try! decoder.decode(random.self, from: randomJSONData)
    }
    
    benchmark("Random Data - Ananda") {
        _ = AnandaRandom.Model.decode(from: randomJSONData)
    }
    
    benchmark("Random Data - SwiftyJSON") {
        _ = try! SwiftyJSONRandom.Model(json: SwiftyJSON.JSON(data: randomJSONData))
    }
}

// 运行基准测试的公共接口
public func runBenchmarks() {
    setupBenchmarks()
    print("🚀 使用 swift-benchmark 运行 JSON 解码性能基准测试")
    print("📖 使用方法:")
    print("   swift run -c release ReerJSONBenchmark")
    print("   或者使用过滤器: swift run -c release ReerJSONBenchmark --filter 'GitHub Events'")
    print("   查看所有选项: swift run -c release ReerJSONBenchmark --help")
    print()
    main()
}

#endif

// MARK: - 向后兼容的 Legacy API

@available(*, deprecated, message: "请使用新的 swift-benchmark: 调用 runBenchmarks() 或直接运行 swift run -c release ReerJSONBenchmark")
public enum Benchmark {
    public static func run(iterations: Int = 1000) {
        #if canImport(Benchmark)
        print("⚠️  注意: 建议使用新的基准测试方法:")
        print("   调用 runBenchmarks() 或")
        print("   运行 swift run -c release ReerJSONBenchmark")
        print("   使用过滤器: swift run -c release ReerJSONBenchmark --filter 'Twitter'")
        print()
        runBenchmarks()
        #else
        print("❌ swift-benchmark 包未找到，回退到旧的实现")
        runAllBenchmarks(iterations: iterations)
        #endif
    }
}

let githubEventsJSONData: Data = {
    let url = Bundle.module.url(forResource: "github_events", withExtension: "json")!
    return try! Data(contentsOf: url)
}()

let twitterJSONData: Data = {
    let url = Bundle.module.url(forResource: "twitter", withExtension: "json")!
    return try! Data(contentsOf: url)
}()

let apacheBuildsJSONData: Data = {
    let url = Bundle.module.url(forResource: "apache_builds", withExtension: "json")!
    return try! Data(contentsOf: url)
}()

let canadaJSONData: Data = {
    let url = Bundle.module.url(forResource: "canada", withExtension: "json")!
    return try! Data(contentsOf: url)
}()

let randomJSONData: Data = {
    let url = Bundle.module.url(forResource: "random", withExtension: "json")!
    return try! Data(contentsOf: url)
}()

// MARK: - Benchmark Implementation

import Darwin

struct BenchmarkResult {
    let name: String
    let decodesPerSecond: Double
    let averageTime: Double
    let iterations: Int
}

// Helper function to measure execution time
func measureTime<T>(_ closure: () throws -> T) rethrows -> (result: T, time: Double) {
    let startTime = CFAbsoluteTimeGetCurrent()
    let result = try closure()
    let timeElapsed = CFAbsoluteTimeGetCurrent() - startTime
    return (result, timeElapsed)
}

// Benchmark function with type conversion moved outside the loop
func benchmark<T: Decodable>(
    name: String,
    decoder: Any,
    jsonData: Data,
    type: T.Type,
    iterations: Int = 10
) -> BenchmarkResult {
    var totalTime: Double = 0
    var successCount = 0
    
    print("Testing \(name)...")
    
    // Move type conversion outside the loop to avoid repeated checks
    if let foundationDecoder = decoder as? JSONDecoder {
        for i in 1...iterations {
            do {
                let (_, time) = try measureTime {
                    return try foundationDecoder.decode(type, from: jsonData)
                }
                totalTime += time
                successCount += 1
            } catch {
                print("  Test \(i) failed: \(error)")
            }
        }
    } else if let reerDecoder = decoder as? ReerJSONDecoder {
        for i in 1...iterations {
            do {
                let (_, time) = try measureTime {
                    return try reerDecoder.decode(type, from: jsonData)
                }
                totalTime += time
                successCount += 1
            } catch {
                print("  Test \(i) failed: \(error)")
            }
        }
    } else if let popDecoder = decoder as? PopJSONDecoder {
        for i in 1...iterations {
            do {
                let (_, time) = try measureTime {
                    return try popDecoder.decode(type, from: jsonData)
                }
                totalTime += time
                successCount += 1
            } catch {
                print("  Test \(i) failed: \(error)")
            }
        }
    } else if let yyDecoder = decoder as? YYJSONDecoder {
        for i in 1...iterations {
            do {
                let (_, time) = try measureTime {
                    return try yyDecoder.decode(type, from: jsonData)
                }
                totalTime += time
                successCount += 1
            } catch {
                print("  Test \(i) failed: \(error)")
            }
        }
    } else if let zippyDecoder = decoder as? ZippyJSON.ZippyJSONDecoder {
        for i in 1...iterations {
            do {
                let (_, time) = try measureTime {
                    return try zippyDecoder.decode(type, from: jsonData)
                }
                totalTime += time
                successCount += 1
            } catch {
                print("  Test \(i) failed: \(error)")
            }
        }
    } else if let ikigaDecoder = decoder as? IkigaJSON.IkigaJSONDecoder {
        for i in 1...iterations {
            do {
                let (_, time) = try measureTime {
                    return try ikigaDecoder.decode(type, from: jsonData)
                }
                totalTime += time
                successCount += 1
            } catch {
                print("  Test \(i) failed: \(error)")
            }
        }
    } else {
        print("Error: Unknown decoder type")
        return BenchmarkResult(name: name, decodesPerSecond: 0, averageTime: 0, iterations: 0)
    }
    
    guard successCount > 0 else {
        return BenchmarkResult(name: name, decodesPerSecond: 0, averageTime: 0, iterations: 0)
    }
    
    let averageTime = totalTime / Double(successCount)
    let decodesPerSecond = 1.0 / averageTime
    
    return BenchmarkResult(
        name: name,
        decodesPerSecond: decodesPerSecond,
        averageTime: averageTime,
        iterations: successCount
    )
}

func benchmarkAction(
    name: String,
    iterations: Int,
    action: () throws -> Void
) -> BenchmarkResult {
    var totalTime: Double = 0
    var successCount = 0
    
    print("Testing \(name)...")
    
    for i in 1...iterations {
        do {
            let (_, time) = try measureTime {
                try action()
            }
            totalTime += time
            successCount += 1
        } catch {
            print("  Test \(i) failed: \(error)")
        }
    }
    
    guard successCount > 0 else {
        return BenchmarkResult(name: name, decodesPerSecond: 0, averageTime: 0, iterations: 0)
    }
    
    let averageTime = totalTime / Double(successCount)
    let decodesPerSecond = 1.0 / averageTime
    
    return BenchmarkResult(
        name: name,
        decodesPerSecond: decodesPerSecond,
        averageTime: averageTime,
        iterations: successCount
    )
}

// Generic benchmark runner for any JSON data and type
func runBenchmark<T: Decodable>(
    datasetName: String,
    jsonData: Data,
    type: T.Type,
    anandaAction: () throws -> Void,
    swiftyJSONAction: () throws -> Void,
    iterations: Int = 100
) -> [BenchmarkResult] {
    print("🚀 Starting \(datasetName) JSON Decoding Benchmark")
    print("Data size: \(jsonData.count) bytes")
    print(String(repeating: "=", count: 60))
    
    var results: [BenchmarkResult] = []
    
    // 1. Foundation JSONDecoder
    let foundationDecoder = Foundation.JSONDecoder()
    foundationDecoder.dateDecodingStrategy = .iso8601
    let foundationResult = benchmark(
        name: "Foundation JSONDecoder",
        decoder: foundationDecoder,
        jsonData: jsonData,
        type: type,
        iterations: iterations
    )
    results.append(foundationResult)
    
    print()
    
    // 2. ReerJSON
    let reerDecoder = ReerJSONDecoder()
    reerDecoder.dateDecodingStrategy = .iso8601
    let reerResult = benchmark(
        name: "ReerJSON",
        decoder: reerDecoder,
        jsonData: jsonData,
        type: type,
        iterations: iterations
    )
    results.append(reerResult)
    
    print()

    // 3. PopJSON
    var popDecoder = PopJSONDecoder()
    popDecoder.dateDecodingStrategy = .iso8601
    let popResult = benchmark(
        name: "PopJSON",
        decoder: popDecoder,
        jsonData: jsonData,
        type: type,
        iterations: iterations
    )
    results.append(popResult)

    print()

    // 4. YYJSON (swift-yyjson)
    var yyDecoder = YYJSONDecoder()
    yyDecoder.dateDecodingStrategy = .iso8601
    let yyResult = benchmark(
        name: "YYJSON (swift-yyjson)",
        decoder: yyDecoder,
        jsonData: jsonData,
        type: type,
        iterations: iterations
    )
    results.append(yyResult)

    print()
    
    // 5. ZippyJSON
    let zippyDecoder = ZippyJSON.ZippyJSONDecoder()
    zippyDecoder.dateDecodingStrategy = .iso8601
    let zippyResult = benchmark(
        name: "ZippyJSON",
        decoder: zippyDecoder,
        jsonData: jsonData,
        type: type,
        iterations: iterations
    )
    results.append(zippyResult)
    
    print()
    
    // 4. IkigaJSON
    var ikigaDecoder = IkigaJSON.IkigaJSONDecoder()
    ikigaDecoder.settings.dateDecodingStrategy = .iso8601
    let ikigaResult = benchmark(
        name: "IkigaJSON",
        decoder: ikigaDecoder,
        jsonData: jsonData,
        type: type,
        iterations: iterations
    )
    results.append(ikigaResult)
    
    print()
    
    // 5. Ananda
    let anandaResult = benchmarkAction(
        name: "Ananda",
        iterations: iterations,
        action: anandaAction
    )
    results.append(anandaResult)
    
    print()
    
    // 6. SwiftyJSON
    let swiftyJSONResult = benchmarkAction(
        name: "SwiftyJSON",
        iterations: iterations,
        action: swiftyJSONAction
    )
    results.append(swiftyJSONResult)
    
    return results
}

// Print benchmark results
func printBenchmarkResults(datasetName: String, results: [BenchmarkResult], iterations: Int) {
    print()
    print(String(repeating: "=", count: 60))
    print("📊 \(datasetName) Benchmark Results Summary")
    print(String(repeating: "=", count: 60))
    
    // Sort by performance
    let sortedResults = results.sorted { $0.decodesPerSecond > $1.decodesPerSecond }
    
    // Find Foundation JSONDecoder as baseline (always use Foundation as 1.00x)
    guard let foundationResult = results.first(where: { $0.name == "Foundation JSONDecoder" }) else {
        print("Error: Foundation JSONDecoder result not found")
        return
    }
    
    // Use safer string formatting methods
    let nameWidth = 25
    let numberWidth = 20
    
    // Use string interpolation to print headers, avoiding format issues
    let headerName = "Decoder".padding(toLength: nameWidth, withPad: " ", startingAt: 0)
    let headerDecodes = "Decodes Per Second".padding(toLength: numberWidth, withPad: " ", startingAt: 0)
    let headerTime = "Average Time (ms)".padding(toLength: numberWidth, withPad: " ", startingAt: 0)
    let headerSpeed = "Relative Speed".padding(toLength: numberWidth, withPad: " ", startingAt: 0)
    
    print("\(headerName) \(headerDecodes) \(headerTime) \(headerSpeed)")
    print(String(repeating: "-", count: 80))
    
    for result in sortedResults {
        let relativeSpeed = result.decodesPerSecond / foundationResult.decodesPerSecond
        
        // Check if values are valid
        let decodesPerSecondStr = result.decodesPerSecond.isFinite ? String(format: "%.2f ops", result.decodesPerSecond) : "N/A"
        let averageTimeStr = result.averageTime.isFinite ? String(format: "%.3f ms", result.averageTime * 1000) : "N/A"
        let relativeSpeedStr = relativeSpeed.isFinite ? String(format: "%.2fx", relativeSpeed) : "N/A"
        
        // Use string interpolation instead of complex formatting
        let paddedName = result.name.padding(toLength: nameWidth, withPad: " ", startingAt: 0)
        let paddedDecodes = decodesPerSecondStr.padding(toLength: numberWidth, withPad: " ", startingAt: 0)
        let paddedTime = averageTimeStr.padding(toLength: numberWidth, withPad: " ", startingAt: 0)
        let paddedSpeed = relativeSpeedStr.padding(toLength: numberWidth, withPad: " ", startingAt: 0)
        
        print("\(paddedName) \(paddedDecodes) \(paddedTime) \(paddedSpeed)")
    }
    
    print()
    print("🏆 Fastest: \(sortedResults.first!.name)")
    print("📊 Baseline: Foundation JSONDecoder (1.00x)")
    print("📈 Average results based on \(iterations) tests")
}

// Run all benchmarks for all five datasets
func runAllBenchmarks(iterations: Int = 100) {
    
    // Store all results for comparison
    var allDatasetResults: [(name: String, results: [BenchmarkResult], size: Int)] = []
    
    // 1. GitHub Events Dataset
    print("📁 Dataset 1/5: GitHub Events")
    let githubResults = runBenchmark(
        datasetName: "GitHub Events",
        jsonData: githubEventsJSONData,
        type: [Event].self,
        anandaAction: { _ = AnandaGitHub.Model.decode(from: githubEventsJSONData) },
        swiftyJSONAction: { _ = try SwiftyJSONGitHub.Model(json: .init(data: githubEventsJSONData)) },
        iterations: iterations
    )
    printBenchmarkResults(datasetName: "GitHub Events", results: githubResults, iterations: iterations)
    allDatasetResults.append(("GitHub Events", githubResults, githubEventsJSONData.count))
    
    print("\n" + String(repeating: "🌟", count: 30) + "\n")
    
    // 2. Twitter Dataset
    print("📁 Dataset 2/5: Twitter")
    let twitterResults = runBenchmark(
        datasetName: "Twitter",
        jsonData: twitterJSONData,
        type: Twitter.self,
        anandaAction: { _ = AnandaTwitter.Model.decode(from: twitterJSONData) },
        swiftyJSONAction: { _ = try SwiftyJSONTwitter.Model(json: .init(data: twitterJSONData)) },
        iterations: iterations
    )
    printBenchmarkResults(datasetName: "Twitter", results: twitterResults, iterations: iterations)
    allDatasetResults.append(("Twitter", twitterResults, twitterJSONData.count))
    
    print("\n" + String(repeating: "🌟", count: 30) + "\n")
    
    // 3. Apache Builds Dataset
    print("📁 Dataset 3/5: Apache Builds")
    let apacheResults = runBenchmark(
        datasetName: "Apache Builds",
        jsonData: apacheBuildsJSONData,
        type: ApacheBuilds.self,
        anandaAction: { _ = AnandaApache.Model.decode(from: apacheBuildsJSONData) },
        swiftyJSONAction: { _ = try SwiftyJSONApache.Model(json: .init(data: apacheBuildsJSONData)) },
        iterations: iterations
    )
    printBenchmarkResults(datasetName: "Apache Builds", results: apacheResults, iterations: iterations)
    allDatasetResults.append(("Apache Builds", apacheResults, apacheBuildsJSONData.count))
    
    print("\n" + String(repeating: "🌟", count: 30) + "\n")
    
    // 4. Canada Dataset
    print("📁 Dataset 4/5: Canada Geography")
    let canadaResults = runBenchmark(
        datasetName: "Canada Geography",
        jsonData: canadaJSONData,
        type: canada.self,
        anandaAction: { _ = AnandaCanada.Model.decode(from: canadaJSONData) },
        swiftyJSONAction: { _ = try SwiftyJSONCanada.Model(json: .init(data: canadaJSONData)) },
        iterations: iterations
    )
    printBenchmarkResults(datasetName: "Canada Geography", results: canadaResults, iterations: iterations)
    allDatasetResults.append(("Canada Geography", canadaResults, canadaJSONData.count))
    
    print("\n" + String(repeating: "🌟", count: 30) + "\n")
    
    // 5. Random Data Dataset
    print("📁 Dataset 5/5: Random Data")
    let randomResults = runBenchmark(
        datasetName: "Random Data",
        jsonData: randomJSONData,
        type: random.self,
        anandaAction: { _ = AnandaRandom.Model.decode(from: randomJSONData) },
        swiftyJSONAction: { _ = try SwiftyJSONRandom.Model(json: .init(data: randomJSONData)) },
        iterations: iterations
    )
    printBenchmarkResults(datasetName: "Random Data", results: randomResults, iterations: iterations)
    allDatasetResults.append(("Random Data", randomResults, randomJSONData.count))
    
    // Overall comparison across all datasets
    print("\n")
    print(String(repeating: "=", count: 90))
    print("🔥 Overall Performance Comparison - All 5 Datasets")
    print(String(repeating: "=", count: 90))
    
    // Create summary table
    print("\n📊 Performance Summary by Dataset:")
    print(String(repeating: "-", count: 90))
    
    let headerDataset = "Dataset".padding(toLength: 20, withPad: " ", startingAt: 0)
    let headerFastest = "Fastest Decoder".padding(toLength: 25, withPad: " ", startingAt: 0)
    let headerPerf = "Performance".padding(toLength: 15, withPad: " ", startingAt: 0)
    let headerSize = "Size (bytes)".padding(toLength: 12, withPad: " ", startingAt: 0)
    let headerComplexity = "Bytes/Op".padding(toLength: 10, withPad: " ", startingAt: 0)
    
    print("\(headerDataset) \(headerFastest) \(headerPerf) \(headerSize) \(headerComplexity)")
    print(String(repeating: "-", count: 90))
    
    for (datasetName, results, size) in allDatasetResults {
        let fastest = results.sorted { $0.decodesPerSecond > $1.decodesPerSecond }.first!
        let complexity = Double(size) / fastest.decodesPerSecond
        
        let paddedDataset = datasetName.padding(toLength: 20, withPad: " ", startingAt: 0)
        let paddedDecoder = fastest.name.padding(toLength: 25, withPad: " ", startingAt: 0)
        let paddedPerf = String(format: "%.1f ops/s", fastest.decodesPerSecond).padding(toLength: 15, withPad: " ", startingAt: 0)
        let paddedSize = String(size).padding(toLength: 12, withPad: " ", startingAt: 0)
        let paddedComplexity = String(format: "%.0f", complexity).padding(toLength: 10, withPad: " ", startingAt: 0)
        
        print("\(paddedDataset) \(paddedDecoder) \(paddedPerf) \(paddedSize) \(paddedComplexity)")
    }
    
    // Decoder comparison across datasets
    print("\n🏆 Decoder Performance Ranking:")
    print(String(repeating: "-", count: 60))
    
    // Calculate average relative performance for each decoder
    let decoderNames = ["Foundation JSONDecoder", "ReerJSON", "PopJSON", "YYJSON (swift-yyjson)", "ZippyJSON", "IkigaJSON", "Ananda", "SwiftyJSON"]
    var decoderAverages: [(String, Double)] = []
    
    for decoderName in decoderNames {
        var totalRelativePerformance = 0.0
        var validDatasets = 0
        
        for (_, results, _) in allDatasetResults {
            if let foundationResult = results.first(where: { $0.name == "Foundation JSONDecoder" }),
               let decoderResult = results.first(where: { $0.name == decoderName }),
               foundationResult.decodesPerSecond > 0 {
                totalRelativePerformance += decoderResult.decodesPerSecond / foundationResult.decodesPerSecond
                validDatasets += 1
            }
        }
        
        if validDatasets > 0 {
            decoderAverages.append((decoderName, totalRelativePerformance / Double(validDatasets)))
        }
    }
    
    decoderAverages.sort { $0.1 > $1.1 }
    
    for (index, (decoderName, avgPerformance)) in decoderAverages.enumerated() {
        let rank = index + 1
        let medal = rank == 1 ? "🥇" : rank == 2 ? "🥈" : rank == 3 ? "🥉" : "  "
        print("\(medal) #\(rank) \(decoderName): \(String(format: "%.2fx", avgPerformance)) average relative performance")
    }
    
    // Data complexity insights
    print("\n📈 Data Complexity Analysis:")
    let sortedByComplexity = allDatasetResults.sorted { 
        let complexity1 = Double($0.size) / $0.results.sorted { $0.decodesPerSecond > $1.decodesPerSecond }.first!.decodesPerSecond
        let complexity2 = Double($1.size) / $1.results.sorted { $0.decodesPerSecond > $1.decodesPerSecond }.first!.decodesPerSecond
        return complexity1 > complexity2
    }
    
    print("从最复杂到最简单:")
    for (index, (datasetName, results, size)) in sortedByComplexity.enumerated() {
        let fastest = results.sorted { $0.decodesPerSecond > $1.decodesPerSecond }.first!
        let complexity = Double(size) / fastest.decodesPerSecond
        print("  \(index + 1). \(datasetName): \(String(format: "%.0f", complexity)) bytes/operation (\(size) bytes)")
    }
}

// MARK: - Encoder Correctness Verification

public func verifyEncoderCorrectness() {
    let foundationEncoder = Foundation.JSONEncoder()
    let foundationNoSlashEncoder = Foundation.JSONEncoder()
    foundationNoSlashEncoder.outputFormatting = [.withoutEscapingSlashes]
    let reerEncoder = ReerJSONEncoder()
    let reerNoSlashEncoder = ReerJSONEncoder()
    reerNoSlashEncoder.outputFormatting = [.withoutEscapingSlashes]
    let popEncoder = PopJSONEncoder()
    var popSlashEncoder = PopJSONEncoder()
    popSlashEncoder.outputFormatting = [.escapeSlashes]
    let yyEncoder = YYJSONEncoder()
    var yySlashEncoder = YYJSONEncoder()
    yySlashEncoder.writeOptions = [.escapeSlashes]
    let ikigaEncoder = IkigaJSON.IkigaJSONEncoder()
    let decoder = Foundation.JSONDecoder()
    decoder.dateDecodingStrategy = .iso8601

    func verify<T: Codable & Equatable>(name: String, data: Data, type: T.Type) {
        let original: T
        do {
            let d = Foundation.JSONDecoder()
            d.dateDecodingStrategy = .iso8601
            original = try d.decode(type, from: data)
        } catch {
            print("❌ \(name): Failed to decode original data - \(error)")
            return
        }

        func checkEncoder(_ encoderName: String, encode: () throws -> Data) {
            do {
                let encoded = try encode()
                let decoded = try decoder.decode(type, from: encoded)
                if decoded == original {
                    print("  ✅ \(encoderName): OK (\(encoded.count) bytes)")
                } else {
                    print("  ❌ \(encoderName): MISMATCH! Decoded object differs from original")
                    let foundationEncoded = try! foundationEncoder.encode(original)
                    let snippet1 = String(data: foundationEncoded, encoding: .utf8)!.prefix(200)
                    let snippet2 = String(data: encoded, encoding: .utf8)!.prefix(200)
                    print("     Foundation output: \(snippet1)...")
                    print("     Encoder output:   \(snippet2)...")
                }
            } catch {
                print("  ❌ \(encoderName): ENCODE ERROR - \(error)")
            }
        }

        print("📁 \(name) (\(data.count) bytes)")
        checkEncoder("Foundation JSONEncoder") { try foundationEncoder.encode(original) }
        checkEncoder("Foundation (no \\/)") { try foundationNoSlashEncoder.encode(original) }
        checkEncoder("ReerJSONEncoder") { try reerEncoder.encode(original) }
        checkEncoder("ReerJSONEncoder (no \\/)") { try reerNoSlashEncoder.encode(original) }
        checkEncoder("PopJSONEncoder") { try popEncoder.encode(original) }
        checkEncoder("PopJSONEncoder (\\/)") { try popSlashEncoder.encode(original) }
        checkEncoder("YYJSONEncoder (swift-yyjson)") { try yyEncoder.encode(original) }
        checkEncoder("YYJSONEncoder (\\/)") { try yySlashEncoder.encode(original) }
        checkEncoder("IkigaJSONEncoder") { try ikigaEncoder.encode(original) }
    }

    verify(name: "Twitter", data: twitterJSONData, type: Twitter.self)
    verify(name: "Apache Builds", data: apacheBuildsJSONData, type: ApacheBuilds.self)
    verify(name: "Canada Geography", data: canadaJSONData, type: canada.self)
    verify(name: "Random Data", data: randomJSONData, type: random.self)
}

// MARK: - Encoder Benchmarks

public func runEncoderBenchmarks(iterations: Int = 1000) {
    setvbuf(stdout, nil, _IONBF, 0)
    print()
    print(String(repeating: "=", count: 90))
    print("🔥 JSON Encoder Performance Benchmark (\(iterations) iterations)")
    print(String(repeating: "=", count: 90))
    print()

    let encoderFactories: [() -> (name: String, encode: (Encodable) throws -> Data)] = [
        {(
            name: "Foundation JSONEncoder",
            encode: {
                let e = Foundation.JSONEncoder()
                return { value in try e.encode(value) }
            }()
        )},
        {(
            name: "Foundation (no \\/)",
            encode: {
                let e = Foundation.JSONEncoder()
                e.outputFormatting = [.withoutEscapingSlashes]
                return { value in try e.encode(value) }
            }()
        )},
        {(
            name: "ReerJSONEncoder",
            encode: {
                let e = ReerJSONEncoder()
                return { value in try e.encode(value) }
            }()
        )},
        {(
            name: "ReerJSONEncoder (no \\/)",
            encode: {
                let e = ReerJSONEncoder()
                e.outputFormatting = [.withoutEscapingSlashes]
                return { value in try e.encode(value) }
            }()
        )},
        {(
            name: "PopJSONEncoder",
            encode: {
                let e = PopJSONEncoder()
                return { value in try e.encode(value) }
            }()
        )},
        {(
            name: "PopJSONEncoder (\\/)",
            encode: {
                var e = PopJSONEncoder()
                e.outputFormatting = [.escapeSlashes]
                return { value in try e.encode(value) }
            }()
        )},
        {(
            name: "YYJSONEncoder (swift-yyjson)",
            encode: {
                let e = YYJSONEncoder()
                return { value in try e.encode(value) }
            }()
        )},
        {(
            name: "YYJSONEncoder (\\/)",
            encode: {
                var e = YYJSONEncoder()
                e.writeOptions = [.escapeSlashes]
                return { value in try e.encode(value) }
            }()
        )},
        {(
            name: "IkigaJSONEncoder",
            encode: {
                let e = IkigaJSON.IkigaJSONEncoder()
                return { value in try e.encode(value) }
            }()
        )},
    ]

    func runForDataset<T: Codable>(name: String, data: Data, type: T.Type) {
        let decoder = Foundation.JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        guard let object = try? decoder.decode(type, from: data) else {
            print("❌ Failed to decode \(name) for encoder benchmark")
            return
        }

        print("📁 Encoder Benchmark: \(name) (\(data.count) bytes)")
        print(String(repeating: "-", count: 78))

        var results: [(name: String, avgTime: Double, opsPerSec: Double)] = []

        for factory in encoderFactories {
            let encoder = factory()
            // Warmup & correctness check
            do {
                _ = try encoder.encode(object)
            } catch {
                print("  ❌ \(encoder.name) failed on \(name): \(error)")
                continue
            }
            var totalTime: Double = 0
            var success = 0
            for _ in 0..<iterations {
                autoreleasepool {
                    let start = CFAbsoluteTimeGetCurrent()
                    _ = try! encoder.encode(object)
                    totalTime += CFAbsoluteTimeGetCurrent() - start
                    success += 1
                }
            }
            let avg = totalTime / Double(success)
            let ops = 1.0 / avg
            results.append((name: encoder.name, avgTime: avg, opsPerSec: ops))
        }

        let baseline = results.first { $0.name == "Foundation JSONEncoder" }?.opsPerSec ?? 1.0

        let nameW = 30
        let timeW = 16
        let opsW = 16
        let speedW = 12
        print(
            "Encoder".padding(toLength: nameW, withPad: " ", startingAt: 0)
            + "Avg Time (ms)".padding(toLength: timeW, withPad: " ", startingAt: 0)
            + "Ops/sec".padding(toLength: opsW, withPad: " ", startingAt: 0)
            + "Relative".padding(toLength: speedW, withPad: " ", startingAt: 0)
        )
        print(String(repeating: "-", count: 78))

        for r in results.sorted(by: { $0.opsPerSec > $1.opsPerSec }) {
            let rel = r.opsPerSec / baseline
            print(
                r.name.padding(toLength: nameW, withPad: " ", startingAt: 0)
                + String(format: "%.3f ms", r.avgTime * 1000).padding(toLength: timeW, withPad: " ", startingAt: 0)
                + String(format: "%.1f", r.opsPerSec).padding(toLength: opsW, withPad: " ", startingAt: 0)
                + String(format: "%.2fx", rel).padding(toLength: speedW, withPad: " ", startingAt: 0)
            )
        }
        print()
    }

    runForDataset(name: "Twitter", data: twitterJSONData, type: Twitter.self)
    runForDataset(name: "Apache Builds", data: apacheBuildsJSONData, type: ApacheBuilds.self)
    runForDataset(name: "Canada Geography", data: canadaJSONData, type: canada.self)
    runForDataset(name: "Random Data", data: randomJSONData, type: random.self)
}

// MARK: - Decoder Benchmarks

private struct DecoderBenchResult {
    let name: String
    let avgTime: Double
    var opsPerSec: Double { 1.0 / avgTime }
}

public func runDecoderBenchmarks(iterations: Int = 1000) {
    setvbuf(stdout, nil, _IONBF, 0)
    print()
    print(String(repeating: "=", count: 90))
    print("🔥 JSON Decoder Performance Benchmark (\(iterations) iterations)")
    print(String(repeating: "=", count: 90))
    print()

    func runForDataset<T: Decodable>(name: String, data: Data, type: T.Type) {
        let fDec = Foundation.JSONDecoder(); fDec.dateDecodingStrategy = .iso8601
        let rDec = ReerJSONDecoder(); rDec.dateDecodingStrategy = .iso8601
        var pDec = PopJSONDecoder(); pDec.dateDecodingStrategy = .iso8601
        var yDec = YYJSONDecoder(); yDec.dateDecodingStrategy = .iso8601
        let zDec = ZippyJSON.ZippyJSONDecoder(); zDec.dateDecodingStrategy = .iso8601
        var iDec = IkigaJSON.IkigaJSONDecoder(); iDec.settings.dateDecodingStrategy = .iso8601

        guard (try? fDec.decode(type, from: data)) != nil else {
            print("❌ \(name): cannot decode original"); return
        }

        print("📁 Decoder Benchmark: \(name) (\(data.count) bytes)")
        print(String(repeating: "-", count: 78))

        func timeDecode(_ dName: String, _ decode: () throws -> T) -> DecoderBenchResult {
            // Warmup & correctness check
            do {
                _ = try decode()
            } catch {
                print("  ❌ \(dName) failed on \(name): \(error)")
                return DecoderBenchResult(name: dName, avgTime: .infinity)
            }
            var total: Double = 0
            for _ in 0..<iterations {
                autoreleasepool {
                    let s = CFAbsoluteTimeGetCurrent()
                    _ = try! decode()
                    total += CFAbsoluteTimeGetCurrent() - s
                }
            }
            return DecoderBenchResult(name: dName, avgTime: total / Double(iterations))
        }

        let results = [
            timeDecode("Foundation JSONDecoder") { try fDec.decode(type, from: data) },
            timeDecode("ReerJSONDecoder") { try rDec.decode(type, from: data) },
            timeDecode("PopJSONDecoder") { try pDec.decode(type, from: data) },
            timeDecode("YYJSONDecoder (swift-yyjson)") { try yDec.decode(type, from: data) },
            timeDecode("ZippyJSONDecoder") { try zDec.decode(type, from: data) },
            timeDecode("IkigaJSONDecoder") { try iDec.decode(type, from: data) },
        ]

        let baseline = results.first!.avgTime
        let sorted = results.sorted { $0.avgTime < $1.avgTime }

        let nameW = 30
        let timeW = 16
        let opsW = 16
        let speedW = 12
        print(
            "Decoder".padding(toLength: nameW, withPad: " ", startingAt: 0)
            + "Avg Time (ms)".padding(toLength: timeW, withPad: " ", startingAt: 0)
            + "Ops/sec".padding(toLength: opsW, withPad: " ", startingAt: 0)
            + "Relative".padding(toLength: speedW, withPad: " ", startingAt: 0)
        )
        print(String(repeating: "-", count: 78))

        for r in sorted {
            print(
                r.name.padding(toLength: nameW, withPad: " ", startingAt: 0)
                + String(format: "%.3f ms", r.avgTime * 1000).padding(toLength: timeW, withPad: " ", startingAt: 0)
                + String(format: "%.1f", r.opsPerSec).padding(toLength: opsW, withPad: " ", startingAt: 0)
                + String(format: "%.2fx", baseline / r.avgTime).padding(toLength: speedW, withPad: " ", startingAt: 0)
            )
        }
        print()
    }

    runForDataset(name: "GitHub Events", data: githubEventsJSONData, type: [Event].self)
    runForDataset(name: "Twitter", data: twitterJSONData, type: Twitter.self)
    runForDataset(name: "Apache Builds", data: apacheBuildsJSONData, type: ApacheBuilds.self)
    runForDataset(name: "Canada Geography", data: canadaJSONData, type: canada.self)
    runForDataset(name: "Random Data", data: randomJSONData, type: random.self)
}

// MARK: - 主入口点（用于直接运行）

#if canImport(Benchmark)
// 当作为可执行文件运行时，自动设置基准测试
private func setupGlobalBenchmarks() {
    setupBenchmarks()
}

// 调用设置函数
private let _setupBenchmarks: Void = setupGlobalBenchmarks()
#endif
