import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolConfig: Hashable, Sendable, JSON.Coded {
        @Named("requiresApproval")
        public var requiresApproval: Bool?
        public var alias: String?

        public init(requiresApproval: Bool? = nil, alias: String? = nil) {
            self.requiresApproval = requiresApproval
            self.alias = alias
        }
    }
}
