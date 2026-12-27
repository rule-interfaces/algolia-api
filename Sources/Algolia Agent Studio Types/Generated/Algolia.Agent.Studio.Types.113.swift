public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringArrayParam: Hashable, Sendable, JSON.Coded {
        public var exposed: Bool
        public var `default`: [String]?
        public var constraint: Algolia.Agent.Studio.StringArrayParamConstraint?
        public var merge: Bool?

        public init(exposed: Bool, default: [String]? = nil, constraint: Algolia.Agent.Studio.StringArrayParamConstraint? = nil, merge: Bool? = nil) {
            self.exposed = exposed
            self.`default` = `default`
            self.constraint = constraint
            self.merge = merge
        }
    }
}
