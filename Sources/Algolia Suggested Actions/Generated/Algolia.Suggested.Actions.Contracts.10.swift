public import Algolia_Suggested_Actions_Types
public import JSON

extension Algolia.Suggested.Actions.Path.V2 {
    public struct Suggestion: Sendable {
        package let contract: AlgoliaSuggestedActionsContracts.API
        package let suggestionId: String
    }
}

extension Algolia.Suggested.Actions.Path.V2 {
    public func suggestion(_ suggestionId: String) -> Algolia.Suggested.Actions.Path.V2.Suggestion { .init(contract: contract, suggestionId: suggestionId) }
}

extension Algolia.Suggested.Actions.Path.V2.Suggestion {
    public func get() async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Suggestion { try await self.contract.v2.suggestedActions.get(suggestionId: self.suggestionId) }

    public func dismiss(userId: String) async throws(Algolia.Suggested.Actions.Failure) -> JSON {
        try await self.contract.v2.suggestedActions.dismiss(suggestionId: self.suggestionId, AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Dismiss(userId: userId))
    }

    public func undoDismiss(userId: String) async throws(Algolia.Suggested.Actions.Failure) -> JSON {
        try await self.contract.v2.suggestedActions.undoDismiss(suggestionId: self.suggestionId, AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.UndoDismiss(userId: userId))
    }
}
