public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuidedActionSequence: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var actions: [Algolia.Suggested.Actions.GuidedAction]?

        public init(description: String? = nil, actions: [Algolia.Suggested.Actions.GuidedAction]? = nil) {
            self.description = description
            self.actions = actions
        }
    }
}
