public import Algolia_Suggested_Actions_Types

extension Algolia.Suggested.Actions.Path.V2 {
    public struct Goals: Sendable {
        package let contract: AlgoliaSuggestedActionsContracts.API
    }
}

extension Algolia.Suggested.Actions.Path.V2 {
    public var goals: Algolia.Suggested.Actions.Path.V2.Goals { .init(contract: contract) }
}

extension Algolia.Suggested.Actions.Path.V2.Goals {
    public func list(appId: String, index: String) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.ListGoalsResponse {
        try await self.contract.v2.goals.list(AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.ListQuery(appId: appId, index: index))
    }

    public func create(
        appId: String,
        index: String,
        originalGoal: String,
        refinedGoal: String,
        createdBy: String,
        metric: String? = nil,
        target: String? = nil,
        timeframe: String? = nil
    ) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Goal {
        try await self.contract.v2.goals.create(
            AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.Create(
                appId: appId,
                index: index,
                originalGoal: originalGoal,
                refinedGoal: refinedGoal,
                createdBy: createdBy,
                metric: metric,
                target: target,
                timeframe: timeframe
            )
        )
    }
}
