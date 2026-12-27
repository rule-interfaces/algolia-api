public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringArrayParamConstraint: Hashable, Sendable, JSON.Coded {
        public var values: [String]?

        public init(values: [String]? = nil) {
            self.values = values
        }
    }
}
