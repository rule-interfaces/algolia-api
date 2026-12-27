#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Query_Suggestions
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Get.route", expected: 3) { Benchmark.consume(AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Get.route) }
            Self.record("AlgoliaQuerySuggestionsContracts.API.V1.Configs.List.route", expected: 2) { Benchmark.consume(AlgoliaQuerySuggestionsContracts.API.V1.Configs.List.route) }
            Self.record("AlgoliaQuerySuggestionsContracts.API.V1.Configs.Create.route", expected: 2) { Benchmark.consume(AlgoliaQuerySuggestionsContracts.API.V1.Configs.Create.route) }
            Self.record("AlgoliaQuerySuggestionsContracts.API.V1.Configs.Get.route", expected: 2) { Benchmark.consume(AlgoliaQuerySuggestionsContracts.API.V1.Configs.Get.route) }
            Self.record("AlgoliaQuerySuggestionsContracts.API.V1.Configs.Replace.route", expected: 2) { Benchmark.consume(AlgoliaQuerySuggestionsContracts.API.V1.Configs.Replace.route) }
            Self.record("AlgoliaQuerySuggestionsContracts.API.V1.Configs.Delete.route", expected: 2) { Benchmark.consume(AlgoliaQuerySuggestionsContracts.API.V1.Configs.Delete.route) }
            Self.record("AlgoliaQuerySuggestionsContracts.API.V1.Logs.Get.route", expected: 2) { Benchmark.consume(AlgoliaQuerySuggestionsContracts.API.V1.Logs.Get.route) }
        }
    }
#endif
