import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        public var role: Algolia.Agent.Studio.MessageResponse.Role
        public var parts: [Algolia.Agent.Studio.MessagePart]
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var model: String?
        @Named("inputTokens")
        public var inputTokens: Int64?
        @Named("outputTokens")
        public var outputTokens: Int64?
        @Named("reasoningTokens")
        public var reasoningTokens: Int64?
        @Named("inputTokenDetails")
        public var inputTokenDetails: [String: Int64]?
        @Named("outputTokenDetails")
        public var outputTokenDetails: [String: Int64]?
        @Named("isCacheHit")
        public var isCacheHit: Bool?
        @Named("turnContext")
        public var turnContext: JSON?
        public var events: [Algolia.Agent.Studio.MessageEvent]?
        public var guardrail: Algolia.Agent.Studio.GuardrailOutcome?
        public var metadata: JSON?
        @Named("promptShortcut")
        public var promptShortcut: Algolia.Agent.Studio.PromptShortcutResponse?

        public init(
            id: String,
            conversationId: String,
            role: Algolia.Agent.Studio.MessageResponse.Role,
            parts: [Algolia.Agent.Studio.MessagePart],
            createdAt: String,
            updatedAt: String,
            model: String? = nil,
            inputTokens: Int64? = nil,
            outputTokens: Int64? = nil,
            reasoningTokens: Int64? = nil,
            inputTokenDetails: [String: Int64]? = nil,
            outputTokenDetails: [String: Int64]? = nil,
            isCacheHit: Bool? = nil,
            turnContext: JSON? = nil,
            events: [Algolia.Agent.Studio.MessageEvent]? = nil,
            guardrail: Algolia.Agent.Studio.GuardrailOutcome? = nil,
            metadata: JSON? = nil,
            promptShortcut: Algolia.Agent.Studio.PromptShortcutResponse? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.role = role
            self.parts = parts
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.model = model
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.reasoningTokens = reasoningTokens
            self.inputTokenDetails = inputTokenDetails
            self.outputTokenDetails = outputTokenDetails
            self.isCacheHit = isCacheHit
            self.turnContext = turnContext
            self.events = events
            self.guardrail = guardrail
            self.metadata = metadata
            self.promptShortcut = promptShortcut
        }
    }
}

extension Algolia.Agent.Studio.MessageResponse.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.MessageResponse {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}
