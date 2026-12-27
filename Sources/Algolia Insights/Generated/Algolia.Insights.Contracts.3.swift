public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaInsightsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var events: AlgoliaInsightsContracts.API.V1.Events { get }
            var usertokens: AlgoliaInsightsContracts.API.V1.Usertokens { get }
        }
    }
}

extension AlgoliaInsightsContracts.API.V1: HTTP.Interface {}
