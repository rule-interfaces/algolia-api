public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSuggestionsResponse: Hashable, Sendable, JSON.Coded {
        public var suggestions: [Algolia.Suggested.Actions.Suggestion]?

        public init(suggestions: [Algolia.Suggested.Actions.Suggestion]? = nil) {
            self.suggestions = suggestions
        }
    }
}
