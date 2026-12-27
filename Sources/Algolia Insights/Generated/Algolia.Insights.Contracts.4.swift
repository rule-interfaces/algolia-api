public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaInsightsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: AlgoliaInsightsContracts.API.V1 { get }
        }
    }
}

extension AlgoliaInsightsContracts.API: HTTP.Interface {}
