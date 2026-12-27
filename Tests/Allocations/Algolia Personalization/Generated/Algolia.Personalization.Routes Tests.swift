#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Personalization
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Get.route", expected: 2) {
                Benchmark.consume(AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Get.route)
            }
            Self.record("AlgoliaPersonalizationContracts.API.V1.Profiles.Delete.route", expected: 2) { Benchmark.consume(AlgoliaPersonalizationContracts.API.V1.Profiles.Delete.route) }
            Self.record("AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Get.route", expected: 2) {
                Benchmark.consume(AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Get.route)
            }
            Self.record("AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Update.route", expected: 2) {
                Benchmark.consume(AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Update.route)
            }
        }
    }
#endif
