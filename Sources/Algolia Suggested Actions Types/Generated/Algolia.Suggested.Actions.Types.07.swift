public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceGoalSuggestionsResponse: Hashable, Sendable, JSON.Coded {
        public var goal: Algolia.Suggested.Actions.Goal?
        public var suggestions: [Algolia.Suggested.Actions.Suggestion]?

        public init(goal: Algolia.Suggested.Actions.Goal? = nil, suggestions: [Algolia.Suggested.Actions.Suggestion]? = nil) {
            self.goal = goal
            self.suggestions = suggestions
        }
    }
}
