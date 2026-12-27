public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanParam: Hashable, Sendable, JSON.Coded {
        public var exposed: Bool
        public var `default`: Bool?

        public init(exposed: Bool, default: Bool? = nil) {
            self.exposed = exposed
            self.`default` = `default`
        }
    }
}
