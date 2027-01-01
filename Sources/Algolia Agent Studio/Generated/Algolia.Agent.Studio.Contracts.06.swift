public import Algolia_Agent_Studio_Types
public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaAgentStudioContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var allowedDomains: AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains { get }
            var cache: AlgoliaAgentStudioContracts.API.V1.Agents.Cache { get }
            var conversations: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations { get }
            func list(_ query: AlgoliaAgentStudioContracts.API.V1.Agents.Request.ListQuery) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedAgentsResponse
            func create(_ request: AlgoliaAgentStudioContracts.API.V1.Agents.Request.Create) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse
            func get(agentId: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse
            func update(
                agentId: String,
                _ request: AlgoliaAgentStudioContracts.API.V1.Agents.Request.Update
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse
            func delete(agentId: String) async throws(Algolia.Agent.Studio.Failure)
            func completionsStream(
                agentId: String,
                _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery,
                _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders,
                _ request: Algolia.Agent.Studio.AgentCompletionRequestUnion
            ) async throws(Algolia.Agent.Studio.Failure) -> Async.Sequence.Witness<JSON, Algolia.Agent.Studio.Failure>
            func completions(
                agentId: String,
                _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery,
                _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders,
                _ request: Algolia.Agent.Studio.AgentCompletionRequestUnion
            ) async throws(Algolia.Agent.Studio.Failure) -> JSON
            func publish(agentId: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse
            func tasks(
                agentId: String,
                _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Request.TasksQuery,
                _ request: AlgoliaAgentStudioContracts.API.V1.Agents.Request.Tasks
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.TaskResponse
            func unpublish(agentId: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/agents"
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Request.ListQuery.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/agents"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Agents.Request.Create.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/agents"
        \.agentId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agent-studio/1/agents"
        \.agentId
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Agents.Request.Update.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent-studio/1/agents"
        \.agentId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Completions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/agents"
        \.agentId
        "completions"
        HTTP.Query.Pair("stream", "false")
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery.self)
        HTTP.Header.record(AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders.self)
        HTTP.Body.json(Algolia.Agent.Studio.AgentCompletionRequestUnion.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.CompletionsStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/agents"
        \.agentId
        "completions"
        HTTP.Query.Pair("stream", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery.self)
        HTTP.Header.record(AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders.self)
        HTTP.Body.json(Algolia.Agent.Studio.AgentCompletionRequestUnion.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/agents"
        \.agentId
        "publish"
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Tasks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/agents"
        \.agentId
        "tasks"
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Request.TasksQuery.self)
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Agents.Request.Tasks.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Unpublish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/agents"
        \.agentId
        "unpublish"
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?
        @Named("providerId")
        public var providerId: String?

        public init(page: Int64? = nil, limit: Int64? = nil, providerId: String? = nil) {
            self.page = page
            self.limit = limit
            self.providerId = providerId
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var instructions: String
        public var description: String?
        @Named("providerId")
        public var providerId: String?
        public var model: String?
        @Named("systemPrompt")
        public var systemPrompt: String?
        @Named("templateType")
        public var templateType: String?
        public var config: JSON?
        public var tools: [Algolia.Agent.Studio.ToolConfigInput]?

        public init(
            name: String,
            instructions: String,
            description: String? = nil,
            providerId: String? = nil,
            model: String? = nil,
            systemPrompt: String? = nil,
            templateType: String? = nil,
            config: JSON? = nil,
            tools: [Algolia.Agent.Studio.ToolConfigInput]? = nil
        ) {
            self.name = name
            self.instructions = instructions
            self.description = description
            self.providerId = providerId
            self.model = model
            self.systemPrompt = systemPrompt
            self.templateType = templateType
            self.config = config
            self.tools = tools
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        @Named("providerId")
        public var providerId: String?
        public var model: String?
        public var instructions: String?
        @Named("systemPrompt")
        public var systemPrompt: String?
        public var config: JSON?
        public var tools: [Algolia.Agent.Studio.ToolConfigInput]?
        @Named("templateType")
        public var templateType: String?

        public init(
            name: String? = nil,
            description: String? = nil,
            providerId: String? = nil,
            model: String? = nil,
            instructions: String? = nil,
            systemPrompt: String? = nil,
            config: JSON? = nil,
            tools: [Algolia.Agent.Studio.ToolConfigInput]? = nil,
            templateType: String? = nil
        ) {
            self.name = name
            self.description = description
            self.providerId = providerId
            self.model = model
            self.instructions = instructions
            self.systemPrompt = systemPrompt
            self.config = config
            self.tools = tools
            self.templateType = templateType
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CompletionsQuery: Hashable, Sendable, Form.Coded {
        @Named("compatibilityMode")
        public var compatibilityMode: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery.CompatibilityMode
        public var cache: Bool?
        public var memory: Bool?
        public var analytics: Bool?
        public var ephemeral: Bool?

        public init(
            compatibilityMode: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery.CompatibilityMode,
            cache: Bool? = nil,
            memory: Bool? = nil,
            analytics: Bool? = nil,
            ephemeral: Bool? = nil
        ) {
            self.compatibilityMode = compatibilityMode
            self.cache = cache
            self.memory = memory
            self.analytics = analytics
            self.ephemeral = ephemeral
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request {
    public struct CompletionsHeaders: Hashable, HTTP.Header.Record {
        public var xAlgoliaSecureUserToken: String?

        public init(xAlgoliaSecureUserToken: String? = nil) {
            self.xAlgoliaSecureUserToken = xAlgoliaSecureUserToken
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TasksQuery: Hashable, Sendable, Form.Coded {
        public var stream: Bool?
        public var cache: Bool?
        public var analytics: Bool?

        public init(stream: Bool? = nil, cache: Bool? = nil, analytics: Bool? = nil) {
            self.stream = stream
            self.cache = cache
            self.analytics = analytics
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var input: JSON
        public var task: String?
        public var kind: String?
        public var configuration: Algolia.Agent.Studio.AgentTestConfiguration?

        public init(input: JSON, task: String? = nil, kind: String? = nil, configuration: Algolia.Agent.Studio.AgentTestConfiguration? = nil) {
            self.input = input
            self.task = task
            self.kind = kind
            self.configuration = configuration
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery.CompatibilityMode {
    public var description: String { rawValue }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery {
    public enum CompatibilityMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aiSdk4 = "ai-sdk-4"
        case aiSdk5 = "ai-sdk-5"
        case agUi = "ag-ui"
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders {
    public static var names: [String] { ["X-Algolia-Secure-User-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAlgoliaSecureUserToken: values.xAlgoliaSecureUserToken)
    }

    public var values: Values { .init(xAlgoliaSecureUserToken: xAlgoliaSecureUserToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Algolia-Secure-User-Token")
        public var xAlgoliaSecureUserToken: String?

        public init(xAlgoliaSecureUserToken: String? = nil) {
            self.xAlgoliaSecureUserToken = xAlgoliaSecureUserToken
        }
    }
}
