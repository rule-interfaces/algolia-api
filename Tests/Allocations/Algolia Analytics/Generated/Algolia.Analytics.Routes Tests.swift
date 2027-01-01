#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Analytics
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaAnalyticsContracts.API.V2.Searches.Count.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Searches.Count.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Searches.NoResults.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Searches.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Searches.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Hits.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Hits.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Users.Count.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Users.Count.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Filters.GetQuery.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Filters.GetQuery.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Filters.GetAttribute.route", expected: 3) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Filters.GetAttribute.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Countries.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Countries.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Get.route", expected: 3) {
                Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Get.route)
            }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Clicks.Positions.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Get.route", expected: 3) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Get.route", expected: 2) {
                Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Get.route)
            }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Get.route", expected: 2) {
                Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Get.route)
            }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Status.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Status.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Create.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Create.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Abtests.List.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Abtests.List.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Abtests.Create.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Abtests.Create.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Abtests.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Abtests.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Abtests.Delete.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Abtests.Delete.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V2.Abtests.Stop.route", expected: 3) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V2.Abtests.Stop.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Get.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Create.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Create.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Create.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Create.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Create.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Create.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Create.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Create.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Create.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Create.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Get.route", expected: 5) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Get.route", expected: 3) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Update.route", expected: 3) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Update.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Apply.route", expected: 4) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Apply.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.List.route", expected: 4) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.List.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Create.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Create.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Get.route", expected: 4) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Get.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Delete.route", expected: 2) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Delete.route) }
            Self.record("AlgoliaAnalyticsContracts.API.V3.Abtests.Stop.route", expected: 3) { Benchmark.consume(AlgoliaAnalyticsContracts.API.V3.Abtests.Stop.route) }
            Self.record("Algolia.Analytics.Joined.Fields.shape", expected: 2) { Benchmark.consume(Algolia.Analytics.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Algolia.Analytics.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Algolia.Analytics.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Algolia.Analytics.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Algolia.Analytics.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Algolia.Analytics.Joined<Swift.Int64> = [1, 2]
                Self.record("Algolia.Analytics.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Algolia.Analytics.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
