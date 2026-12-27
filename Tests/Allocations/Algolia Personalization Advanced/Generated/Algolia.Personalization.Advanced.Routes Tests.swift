#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Personalization_Advanced
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Get.route", expected: 2) { Benchmark.consume(AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Get.route) }
            Self.record("AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Replace.route", expected: 2) { Benchmark.consume(AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Replace.route) }
            Self.record("AlgoliaPersonalizationAdvancedContracts.API.V2.Users.List.route", expected: 2) { Benchmark.consume(AlgoliaPersonalizationAdvancedContracts.API.V2.Users.List.route) }
            Self.record("AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Get.route", expected: 2) { Benchmark.consume(AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Get.route) }
            Self.record("AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Delete.route", expected: 2) { Benchmark.consume(AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Delete.route) }
            Self.record("AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Get.route", expected: 2) {
                Benchmark.consume(AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Get.route)
            }
            Self.record("AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Compute.route", expected: 3) {
                Benchmark.consume(AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Compute.route)
            }
        }
    }
#endif
