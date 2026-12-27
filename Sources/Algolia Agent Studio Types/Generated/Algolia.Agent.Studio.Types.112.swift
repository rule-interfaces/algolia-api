public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberParam: Hashable, Sendable, JSON.Coded {
        public var exposed: Bool
        public var `default`: Int64?
        public var constraint: Algolia.Agent.Studio.NumberParamConstraint?

        public init(exposed: Bool, default: Int64? = nil, constraint: Algolia.Agent.Studio.NumberParamConstraint? = nil) {
            self.exposed = exposed
            self.`default` = `default`
            self.constraint = constraint
        }
    }
}
