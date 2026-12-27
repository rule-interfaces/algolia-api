#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Insights
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaInsightsContracts.API.V1.Events.Create.route", expected: 2) { Benchmark.consume(AlgoliaInsightsContracts.API.V1.Events.Create.route) }
            Self.record("AlgoliaInsightsContracts.API.V1.Usertokens.Delete.route", expected: 2) { Benchmark.consume(AlgoliaInsightsContracts.API.V1.Usertokens.Delete.route) }
        }
    }
#endif
