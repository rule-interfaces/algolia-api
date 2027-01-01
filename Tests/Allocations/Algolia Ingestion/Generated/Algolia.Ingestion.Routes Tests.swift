#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Ingestion
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaIngestionContracts.API.V1.Push.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Push.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Authentications.Search.Create.route", expected: 2) {
                Benchmark.consume(AlgoliaIngestionContracts.API.V1.Authentications.Search.Create.route)
            }
            Self.record("AlgoliaIngestionContracts.API.V1.Authentications.List.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Authentications.List.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Authentications.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Authentications.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Authentications.Get.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Authentications.Get.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Authentications.Update.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Authentications.Update.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Authentications.Delete.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Authentications.Delete.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Destinations.Search.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Destinations.Search.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Destinations.List.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Destinations.List.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Destinations.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Destinations.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Destinations.Get.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Destinations.Get.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Destinations.Update.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Destinations.Update.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Destinations.Delete.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Destinations.Delete.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.Validate.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.Validate.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.Search.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.Search.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.List.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.List.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.Get.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.Get.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.Update.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.Update.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.Delete.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.Delete.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.ValidateSourceID.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.ValidateSourceID.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.Discover.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.Discover.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Sources.Run.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Sources.Run.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.Search.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.Search.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.Enable.Replace.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.Enable.Replace.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.Disable.Replace.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.Disable.Replace.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.List.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.List.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.Get.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.Get.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.Update.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.Update.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.Delete.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.Delete.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Tasks.Run.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Tasks.Run.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Transformations.Try.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Transformations.Try.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Transformations.Search.Create.route", expected: 2) {
                Benchmark.consume(AlgoliaIngestionContracts.API.V1.Transformations.Search.Create.route)
            }
            Self.record("AlgoliaIngestionContracts.API.V1.Transformations.List.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Transformations.List.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Transformations.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Transformations.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Transformations.Get.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Transformations.Get.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Transformations.Replace.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Transformations.Replace.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Transformations.Delete.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Transformations.Delete.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Transformations.TryTransformationID.route", expected: 3) {
                Benchmark.consume(AlgoliaIngestionContracts.API.V1.Transformations.TryTransformationID.route)
            }
            Self.record("AlgoliaIngestionContracts.API.V1.Runs.Events.List.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Runs.Events.List.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Runs.Events.Get.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Runs.Events.Get.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Runs.List.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Runs.List.route) }
            Self.record("AlgoliaIngestionContracts.API.V1.Runs.Get.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V1.Runs.Get.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Search.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Search.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Enable.Replace.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Enable.Replace.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Disable.Replace.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Disable.Replace.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.List.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.List.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Create.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Create.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Get.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Replace.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Replace.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Update.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Update.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Delete.route", expected: 2) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Delete.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Run.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Run.route) }
            Self.record("AlgoliaIngestionContracts.API.V2.Tasks.Push.route", expected: 3) { Benchmark.consume(AlgoliaIngestionContracts.API.V2.Tasks.Push.route) }
            Self.record("Algolia.Ingestion.Joined.Fields.shape", expected: 2) { Benchmark.consume(Algolia.Ingestion.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Algolia.Ingestion.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Algolia.Ingestion.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Algolia.Ingestion.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Algolia.Ingestion.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Algolia.Ingestion.Joined<Swift.Int64> = [1, 2]
                Self.record("Algolia.Ingestion.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Algolia.Ingestion.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
