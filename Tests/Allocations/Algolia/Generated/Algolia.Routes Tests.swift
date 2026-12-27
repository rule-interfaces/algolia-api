#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaContracts.API.V1.Indexes.All.Queries.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.All.Queries.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.All.Batch.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.All.Batch.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.All.Objects.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.All.Objects.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.All.Recommendations.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.All.Recommendations.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Facets.Query.route", expected: 4) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Facets.Query.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Settings.Get.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Settings.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Settings.Replace.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Settings.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Synonyms.Get.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Synonyms.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Synonyms.Replace.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Synonyms.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Synonyms.Delete.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Synonyms.Delete.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Rules.Batch.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Rules.Batch.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Rules.Clear.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Rules.Clear.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Rules.Search.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Rules.Search.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Rules.Get.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Rules.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Rules.Replace.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Rules.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Rules.Delete.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Rules.Delete.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Task.GetIndexNameTaskId.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Task.GetIndexNameTaskId.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Task.GetIndexNameModel.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Task.GetIndexNameModel.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Get.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Delete.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Delete.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Query.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Query.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Browse.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Browse.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.DeleteIndexName.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.DeleteIndexName.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Get.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Replace.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.DeleteIndexNameObjectId.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.DeleteIndexNameObjectId.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.DeleteByQuery.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.DeleteByQuery.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Clear.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Clear.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Partial.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Partial.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Batch.route", expected: 4) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Batch.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.Operation.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.Operation.route) }
            Self.record("AlgoliaContracts.API.V1.Indexes.List.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Indexes.List.route) }
            Self.record("AlgoliaContracts.API.V1.Keys.List.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Keys.List.route) }
            Self.record("AlgoliaContracts.API.V1.Keys.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Keys.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Keys.Get.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Keys.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Keys.Replace.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Keys.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Keys.Delete.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Keys.Delete.route) }
            Self.record("AlgoliaContracts.API.V1.Keys.Restore.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Keys.Restore.route) }
            Self.record("AlgoliaContracts.API.V1.Dictionaries.All.Settings.Get.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Dictionaries.All.Settings.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Dictionaries.All.Settings.Replace.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Dictionaries.All.Settings.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Dictionaries.All.Languages.Get.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Dictionaries.All.Languages.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Dictionaries.Batch.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Dictionaries.Batch.route) }
            Self.record("AlgoliaContracts.API.V1.Dictionaries.Search.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Dictionaries.Search.route) }
            Self.record("AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AlgoliaContracts.API.V1.Clusters.Mapping.Top.Get.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.Mapping.Top.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Clusters.Mapping.Search.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.Mapping.Search.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Get.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Clusters.Mapping.List.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.Mapping.List.route) }
            Self.record("AlgoliaContracts.API.V1.Clusters.Mapping.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.Mapping.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Clusters.Mapping.Get.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.Mapping.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Clusters.Mapping.Delete.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.Mapping.Delete.route) }
            Self.record("AlgoliaContracts.API.V1.Clusters.List.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Clusters.List.route) }
            Self.record("AlgoliaContracts.API.V1.Security.Sources.Append.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Security.Sources.Append.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Security.Sources.List.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Security.Sources.List.route) }
            Self.record("AlgoliaContracts.API.V1.Security.Sources.Replace.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Security.Sources.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Security.Sources.Delete.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Security.Sources.Delete.route) }
            Self.record("AlgoliaContracts.API.V1.Logs.List.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Logs.List.route) }
            Self.record("AlgoliaContracts.API.V1.Task.Get.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Task.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Facets.Query.route", expected: 4) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Facets.Query.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.All.Batch.Create.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.All.Batch.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Rules.Batch.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Rules.Batch.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Rules.Search.Create.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Rules.Search.Create.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Rules.Get.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Rules.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Rules.Replace.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Rules.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Rules.Delete.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Rules.Delete.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Task.Get.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Task.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Run.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Run.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.List.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.List.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Get.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Get.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Replace.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Replace.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.Delete.route", expected: 2) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.Delete.route) }
            Self.record("AlgoliaContracts.API.V1.Compositions.SortingStrategy.route", expected: 3) { Benchmark.consume(AlgoliaContracts.API.V1.Compositions.SortingStrategy.route) }
        }
    }
#endif
