public import Algolia_Suggested_Actions_Types
public import JSON

extension Algolia.Suggested.Actions.Path.V2 {
    public struct SuggestedActions: Sendable {
        package let contract: AlgoliaSuggestedActionsContracts.API
    }
}

extension Algolia.Suggested.Actions.Path.V2 {
    public var suggestedActions: Algolia.Suggested.Actions.Path.V2.SuggestedActions { .init(contract: contract) }
}

extension Algolia.Suggested.Actions.Path.V2.SuggestedActions {
    public func list(
        targetAppId: String,
        targetIndex: String? = nil,
        userId: String? = nil,
        excludeDismissed: Bool? = nil
    ) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.ListSuggestionsResponse {
        try await self.contract.v2.suggestedActions.list(
            AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.ListQuery(targetAppId: targetAppId, targetIndex: targetIndex, userId: userId, excludeDismissed: excludeDismissed)
        )
    }

    public func create(
        type: AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create.TypeValue,
        target: Algolia.Suggested.Actions.Target,
        provenance: Algolia.Suggested.Actions.Provenance? = nil,
        validFor: String? = nil,
        title: String? = nil,
        description: String? = nil,
        payload: JSON? = nil,
        completion: Algolia.Suggested.Actions.Completion? = nil,
        metadata: JSON? = nil,
        creation: Algolia.Suggested.Actions.Creation? = nil
    ) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Suggestion {
        try await self.contract.v2.suggestedActions.create(
            AlgoliaSuggestedActionsContracts.API.V2.SuggestedActions.Request.Create(
                type: type,
                target: target,
                provenance: provenance,
                validFor: validFor,
                title: title,
                description: description,
                payload: payload,
                completion: completion,
                metadata: metadata,
                creation: creation
            )
        )
    }
}
