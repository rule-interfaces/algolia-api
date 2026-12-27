import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTestConfiguration: Hashable, Sendable, JSON.Coded {
        public var instructions: String
        public var config: JSON
        public var tools: [Algolia.Agent.Studio.ItemsUnion]
        public var id: String?
        @Named("providerId")
        public var providerId: String?
        public var model: String?
        @Named("systemPrompt")
        public var systemPrompt: String?

        public init(instructions: String, config: JSON, tools: [Algolia.Agent.Studio.ItemsUnion], id: String? = nil, providerId: String? = nil, model: String? = nil, systemPrompt: String? = nil) {
            self.instructions = instructions
            self.config = config
            self.tools = tools
            self.id = id
            self.providerId = providerId
            self.model = model
            self.systemPrompt = systemPrompt
        }
    }
}
