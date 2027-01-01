#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Personalization_Advanced
    import Benchmark
    import Form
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
            Self.record("Algolia.Personalization.Advanced.Joined.Fields.shape", expected: 2) { Benchmark.consume(Algolia.Personalization.Advanced.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Algolia.Personalization.Advanced.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Algolia.Personalization.Advanced.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Algolia.Personalization.Advanced.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Algolia.Personalization.Advanced.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Algolia.Personalization.Advanced.Joined<Swift.Int64> = [1, 2]
                Self.record("Algolia.Personalization.Advanced.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Algolia.Personalization.Advanced.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
