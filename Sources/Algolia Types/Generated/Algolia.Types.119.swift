import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionRunSearchResponse: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        @Named("appliedRules")
        public var appliedRules: [Algolia.CompositionRunAppliedRules]?
        @Named("nbInnerQueries")
        public var nbInnerQueries: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(objectId: String, appliedRules: [Algolia.CompositionRunAppliedRules]? = nil, nbInnerQueries: Int64? = nil, additional: [String: JSON] = [:]) {
            self.objectId = objectId
            self.appliedRules = appliedRules
            self.nbInnerQueries = nbInnerQueries
            self.additional = additional
        }
    }
}
