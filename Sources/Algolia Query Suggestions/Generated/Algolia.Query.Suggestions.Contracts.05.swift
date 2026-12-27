public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaQuerySuggestionsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: AlgoliaQuerySuggestionsContracts.API.V1 { get }
        }
    }
}

extension AlgoliaQuerySuggestionsContracts.API: HTTP.Interface {}
