public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var indexes: AlgoliaContracts.API.V1.Indexes { get }
            var keys: AlgoliaContracts.API.V1.Keys { get }
            var dictionaries: AlgoliaContracts.API.V1.Dictionaries { get }
            var clusters: AlgoliaContracts.API.V1.Clusters { get }
            var security: AlgoliaContracts.API.V1.Security { get }
            var logs: AlgoliaContracts.API.V1.Logs { get }
            var task: AlgoliaContracts.API.V1.Task { get }
            var compositions: AlgoliaContracts.API.V1.Compositions { get }
        }
    }
}

extension AlgoliaContracts.API.V1: HTTP.Interface {}
