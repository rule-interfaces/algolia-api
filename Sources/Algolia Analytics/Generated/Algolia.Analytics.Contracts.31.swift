public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAnalyticsContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Patterns: Patterns.Interface, Sendable {
        public protocol Interface {
            var fields: AlgoliaAnalyticsContracts.API.V3.Patterns.Fields { get }
            var timeseries: AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries { get }
            var scalar: AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar { get }
            var table: AlgoliaAnalyticsContracts.API.V3.Patterns.Table { get }
            var distribution: AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution { get }
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns: HTTP.Interface {}
