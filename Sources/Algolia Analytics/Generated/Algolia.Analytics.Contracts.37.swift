public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAnalyticsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v2: AlgoliaAnalyticsContracts.API.V2 { get }
            var v3: AlgoliaAnalyticsContracts.API.V3 { get }
        }
    }
}

extension AlgoliaAnalyticsContracts.API: HTTP.Interface {}
