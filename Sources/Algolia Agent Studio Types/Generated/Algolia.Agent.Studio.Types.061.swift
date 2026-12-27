import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentCompletionAlgoliaParams: Hashable, Sendable, JSON.Coded {
        @Named("mcpServers")
        public var mcpServers: [String: [String: [String: String]]]?
        @Named("searchParameters")
        public var searchParameters: [String: Algolia.Agent.Studio.SearchParametersOverrides]?
        public var indices: [String]?

        public init(mcpServers: [String: [String: [String: String]]]? = nil, searchParameters: [String: Algolia.Agent.Studio.SearchParametersOverrides]? = nil, indices: [String]? = nil) {
            self.mcpServers = mcpServers
            self.searchParameters = searchParameters
            self.indices = indices
        }
    }
}
