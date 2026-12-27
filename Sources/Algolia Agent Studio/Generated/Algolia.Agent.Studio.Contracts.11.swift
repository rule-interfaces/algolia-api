public import Algolia_Agent_Studio_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaAgentStudioContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            var models: AlgoliaAgentStudioContracts.API.V1.Providers.Models { get }
            func list(
                _ query: AlgoliaAgentStudioContracts.API.V1.Providers.Request.ListQuery
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedProviderAuthenticationsResponse
            func create(_ request: AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ProviderAuthenticationResponse
            func get(providerId: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ProviderAuthenticationResponse
            func update(
                providerId: String,
                _ request: AlgoliaAgentStudioContracts.API.V1.Providers.Request.Update
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ProviderAuthenticationResponse
            func delete(providerId: String) async throws(Algolia.Agent.Studio.Failure)
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Providers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/providers"
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Providers.Request.ListQuery.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/providers"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("agent-studio/1/providers/models")
        "agent-studio/1/providers"
        \.providerId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agent-studio/1/providers"
        \.providerId
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Providers.Request.Update.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent-studio/1/providers"
        \.providerId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?

        public init(page: Int64? = nil, limit: Int64? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("providerName")
        public var providerName: AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create.ProviderName
        public var input: Algolia.Agent.Studio.InputUnion

        public init(name: String, providerName: AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create.ProviderName, input: Algolia.Agent.Studio.InputUnion) {
            self.name = name
            self.providerName = providerName
            self.input = input
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var input: Algolia.Agent.Studio.ProviderInput?

        public init(name: String? = nil, input: Algolia.Agent.Studio.ProviderInput? = nil) {
            self.name = name
            self.input = input
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create.ProviderName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openai": .openai
            case "azure_openai": .azureOpenai
            case "google_genai": .googleGenai
            case "google_vertexai": .googleVertexai
            case "deepseek": .deepseek
            case "openai_compatible": .openaiCompatible
            case "algolia_managed_llm": .algoliaManagedLlm
            case "xai": .xai
            case "anthropic": .anthropic
            case "mistralai": .mistralai
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openai: "openai"
        case .azureOpenai: "azure_openai"
        case .googleGenai: "google_genai"
        case .googleVertexai: "google_vertexai"
        case .deepseek: "deepseek"
        case .openaiCompatible: "openai_compatible"
        case .algoliaManagedLlm: "algolia_managed_llm"
        case .xai: "xai"
        case .anthropic: "anthropic"
        case .mistralai: "mistralai"
        case .other(let value): value
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create {
    public enum ProviderName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case azureOpenai
        case googleGenai
        case googleVertexai
        case deepseek
        case openaiCompatible
        case algoliaManagedLlm
        case xai
        case anthropic
        case mistralai
        case other(String)
    }
}
