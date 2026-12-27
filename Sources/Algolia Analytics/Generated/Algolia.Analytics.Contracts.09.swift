public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaAnalyticsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var count: AlgoliaAnalyticsContracts.API.V2.Users.Count { get }
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Users: HTTP.Interface {}
