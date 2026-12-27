import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardedProps: Hashable, Sendable, JSON.Coded {
        public var algolia: Algolia.Agent.Studio.AgentCompletionAlgoliaParams?
        @Named("toolApprovals")
        public var toolApprovals: [String: JSON]?
        public var configuration: Algolia.Agent.Studio.AgentTestConfiguration?

        public init(algolia: Algolia.Agent.Studio.AgentCompletionAlgoliaParams? = nil, toolApprovals: [String: JSON]? = nil, configuration: Algolia.Agent.Studio.AgentTestConfiguration? = nil) {
            self.algolia = algolia
            self.toolApprovals = toolApprovals
            self.configuration = configuration
        }
    }
}
