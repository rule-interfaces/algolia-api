public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAnalyticsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clicks: Clicks.Interface, Sendable {
        public protocol Interface {
            var averageClickPosition: AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition { get }
            var positions: AlgoliaAnalyticsContracts.API.V2.Clicks.Positions { get }
            var clickThroughRate: AlgoliaAnalyticsContracts.API.V2.Clicks.ClickThroughRate { get }
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Clicks: HTTP.Interface {}
