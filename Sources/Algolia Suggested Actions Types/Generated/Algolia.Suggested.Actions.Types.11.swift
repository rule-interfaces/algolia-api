import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuggestionOption: Hashable, Sendable, JSON.Coded {
        @Named("guidedActionSequence")
        public var guidedActionSequence: Algolia.Suggested.Actions.GuidedActionSequence?

        public init(guidedActionSequence: Algolia.Suggested.Actions.GuidedActionSequence? = nil) {
            self.guidedActionSequence = guidedActionSequence
        }
    }
}
