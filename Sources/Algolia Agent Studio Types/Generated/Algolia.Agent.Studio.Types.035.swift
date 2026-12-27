import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentCompletionRequest: Hashable, Sendable, JSON.Coded {
        public var configuration: Algolia.Agent.Studio.AgentTestConfiguration?
        public var messages: Algolia.Agent.Studio.MessagesUnion?
        public var id: String?
        public var algolia: Algolia.Agent.Studio.AgentCompletionAlgoliaParams?
        @Named("toolApprovals")
        public var toolApprovals: JSON?

        public init(
            configuration: Algolia.Agent.Studio.AgentTestConfiguration? = nil,
            messages: Algolia.Agent.Studio.MessagesUnion? = nil,
            id: String? = nil,
            algolia: Algolia.Agent.Studio.AgentCompletionAlgoliaParams? = nil,
            toolApprovals: JSON? = nil
        ) {
            self.configuration = configuration
            self.messages = messages
            self.id = id
            self.algolia = algolia
            self.toolApprovals = toolApprovals
        }
    }
}
