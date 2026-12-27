public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGoalsResponse: Hashable, Sendable, JSON.Coded {
        public var goals: [Algolia.Suggested.Actions.Goal]?

        public init(goals: [Algolia.Suggested.Actions.Goal]? = nil) {
            self.goals = goals
        }
    }
}
