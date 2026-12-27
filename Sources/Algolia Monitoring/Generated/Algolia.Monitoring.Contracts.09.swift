public import Algolia_Monitoring_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaMonitoringContracts.API.V1.Infrastructure {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Period: Period.Interface, Sendable {
        public protocol Interface {
            func get(metric: String, period: String) async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply.Get
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Infrastructure.Period: HTTP.Interface {}

extension AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/infrastructure"
        \.metric
        "period"
        \.period
    }
}

extension AlgoliaMonitoringContracts.API.V1.Infrastructure.Period {
    public enum Reply {}
}

extension AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var metrics: AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply.Get.Metrics?

        public init(metrics: AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply.Get.Metrics? = nil) {
            self.metrics = metrics
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var cpuUsage: [String: [Algolia.Monitoring.ProbesMetric]]?
        public var ramIndexingUsage: [String: [Algolia.Monitoring.ProbesMetric]]?
        public var ramSearchUsage: [String: [Algolia.Monitoring.ProbesMetric]]?
        public var ssdUsage: [String: [Algolia.Monitoring.ProbesMetric]]?
        public var avgBuildTime: [String: [Algolia.Monitoring.ProbesMetric]]?

        public init(
            cpuUsage: [String: [Algolia.Monitoring.ProbesMetric]]? = nil,
            ramIndexingUsage: [String: [Algolia.Monitoring.ProbesMetric]]? = nil,
            ramSearchUsage: [String: [Algolia.Monitoring.ProbesMetric]]? = nil,
            ssdUsage: [String: [Algolia.Monitoring.ProbesMetric]]? = nil,
            avgBuildTime: [String: [Algolia.Monitoring.ProbesMetric]]? = nil
        ) {
            self.cpuUsage = cpuUsage
            self.ramIndexingUsage = ramIndexingUsage
            self.ramSearchUsage = ramSearchUsage
            self.ssdUsage = ssdUsage
            self.avgBuildTime = avgBuildTime
        }
    }
}
