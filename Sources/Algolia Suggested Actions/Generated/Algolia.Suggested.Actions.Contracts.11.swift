public import Algolia_Suggested_Actions_Types
public import Coder
public import IETF_RFC_9562

extension Algolia.Suggested.Actions.Path.V2 {
    public struct Goal: Sendable {
        package let contract: AlgoliaSuggestedActionsContracts.API
        package let goalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Algolia.Suggested.Actions.Path.V2 {
    public func goal(_ goalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Algolia.Suggested.Actions.Path.V2.Goal { .init(contract: contract, goalId: goalId) }
}

extension Algolia.Suggested.Actions.Path.V2.Goal {
    public func get() async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Goal { try await self.contract.v2.goals.get(goalId: self.goalId) }

    public func update(
        originalGoal: String? = nil,
        refinedGoal: String? = nil,
        metric: String? = nil,
        target: String? = nil,
        timeframe: String? = nil
    ) async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Goal {
        try await self.contract.v2.goals.update(
            goalId: self.goalId,
            AlgoliaSuggestedActionsContracts.API.V2.Goals.Request.Update(originalGoal: originalGoal, refinedGoal: refinedGoal, metric: metric, target: target, timeframe: timeframe)
        )
    }

    public func delete() async throws(Algolia.Suggested.Actions.Failure) -> Algolia.Suggested.Actions.Goal { try await self.contract.v2.goals.delete(goalId: self.goalId) }
}
