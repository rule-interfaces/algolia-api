public import Algolia_Suggested_Actions_Types
public import Coder
public import IETF_RFC_9562

extension Algolia.Suggested.Actions.Path.V2.Goal {
    public struct Suggestions: Sendable {
        package let contract: AlgoliaSuggestedActionsContracts.API
        package let goalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Algolia.Suggested.Actions.Path.V2.Goal {
    public var suggestions: Algolia.Suggested.Actions.Path.V2.Goal.Suggestions { .init(contract: contract, goalId: goalId) }
}

extension Algolia.Suggested.Actions.Path.V2.Goal.Suggestions {
    public func list() async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.ListSuggestionsResponse { try await self.contract.v2.goals.suggestions.list(goalId: self.goalId) }

    public func replace(suggestionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.ReplaceGoalSuggestionsResponse {
        try await self.contract.v2.goals.suggestions.replace(goalId: self.goalId, AlgoliaSuggestedActionsContracts.API.V2.Goals.Suggestions.Request.Replace(suggestionIds: suggestionIds))
    }
}
