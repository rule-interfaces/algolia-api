import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultsInjectedItemAppliedRulesInfoResponse: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String

        public init(objectId: String) {
            self.objectId = objectId
        }
    }
}
