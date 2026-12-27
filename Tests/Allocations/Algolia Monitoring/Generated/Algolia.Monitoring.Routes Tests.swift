#if (os(macOS) || os(Linux)) && !DEBUG
    import Algolia_Monitoring
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AlgoliaMonitoringContracts.API.V1.Status.Get.route", expected: 2) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Status.Get.route) }
            Self.record("AlgoliaMonitoringContracts.API.V1.Status.GetClusters.route", expected: 2) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Status.GetClusters.route) }
            Self.record("AlgoliaMonitoringContracts.API.V1.Incidents.Get.route", expected: 2) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Incidents.Get.route) }
            Self.record("AlgoliaMonitoringContracts.API.V1.Incidents.GetClusters.route", expected: 2) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Incidents.GetClusters.route) }
            Self.record("AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Get.route", expected: 2) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Get.route) }
            Self.record("AlgoliaMonitoringContracts.API.V1.Latency.Get.route", expected: 2) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Latency.Get.route) }
            Self.record("AlgoliaMonitoringContracts.API.V1.Indexing.Get.route", expected: 2) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Indexing.Get.route) }
            Self.record("AlgoliaMonitoringContracts.API.V1.Reachability.Probes.Get.route", expected: 3) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Reachability.Probes.Get.route) }
            Self.record("AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Get.route", expected: 3) { Benchmark.consume(AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Get.route) }
        }
    }
#endif
