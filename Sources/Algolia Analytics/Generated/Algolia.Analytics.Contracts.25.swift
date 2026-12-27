public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAnalyticsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var searches: AlgoliaAnalyticsContracts.API.V2.Searches { get }
            var hits: AlgoliaAnalyticsContracts.API.V2.Hits { get }
            var users: AlgoliaAnalyticsContracts.API.V2.Users { get }
            var filters: AlgoliaAnalyticsContracts.API.V2.Filters { get }
            var countries: AlgoliaAnalyticsContracts.API.V2.Countries { get }
            var clicks: AlgoliaAnalyticsContracts.API.V2.Clicks { get }
            var conversions: AlgoliaAnalyticsContracts.API.V2.Conversions { get }
            var status: AlgoliaAnalyticsContracts.API.V2.Status { get }
            var abtests: AlgoliaAnalyticsContracts.API.V2.Abtests { get }
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2: HTTP.Interface {}
