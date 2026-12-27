public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAnalyticsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var patterns: AlgoliaAnalyticsContracts.API.V3.Patterns { get }
            var abtests: AlgoliaAnalyticsContracts.API.V3.Abtests { get }
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3: HTTP.Interface {}
