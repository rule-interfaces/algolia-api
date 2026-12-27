#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Crawler
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Create.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Create.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Get.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Get.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.List.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.List.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Get.route", expected: 4) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Get.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.List.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.List.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Get.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Get.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Update.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Update.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Get.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Get.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Cancel.route", expected: 4) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Cancel.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.List.route", expected: 2) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.List.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Create.route", expected: 2) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Create.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Get.route", expected: 2) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Get.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Update.route", expected: 2) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Update.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Delete.route", expected: 2) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Delete.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Run.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Run.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Pause.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Pause.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Reindex.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Reindex.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.Test.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.Test.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Crawlers.DeleteRuns.route", expected: 3) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Crawlers.DeleteRuns.route) }
            Self.record("AlgoliaCrawlerContracts.API.V1.Domains.List.route", expected: 2) { Benchmark.consume(AlgoliaCrawlerContracts.API.V1.Domains.List.route) }
        }
    }
#endif
