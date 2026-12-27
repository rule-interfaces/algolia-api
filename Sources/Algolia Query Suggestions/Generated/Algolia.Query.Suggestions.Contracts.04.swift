public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaQuerySuggestionsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var configs: AlgoliaQuerySuggestionsContracts.API.V1.Configs { get }
            var logs: AlgoliaQuerySuggestionsContracts.API.V1.Logs { get }
        }
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1: HTTP.Interface {}
