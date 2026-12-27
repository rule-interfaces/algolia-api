import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIProviderCreateInput: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String
        @Named("azureEndpoint")
        public var azureEndpoint: String
        @Named("azureDeployment")
        public var azureDeployment: String
        @Named("apiMode")
        public var apiMode: Algolia.Agent.Studio.AzureOpenAIProviderCreateInput.ApiMode?
        @Named("apiVersion")
        public var apiVersion: String?

        public init(apiKey: String, azureEndpoint: String, azureDeployment: String, apiMode: Algolia.Agent.Studio.AzureOpenAIProviderCreateInput.ApiMode? = nil, apiVersion: String? = nil) {
            self.apiKey = apiKey
            self.azureEndpoint = azureEndpoint
            self.azureDeployment = azureDeployment
            self.apiMode = apiMode
            self.apiVersion = apiVersion
        }
    }
}

extension Algolia.Agent.Studio.AzureOpenAIProviderCreateInput.ApiMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dated": .dated
            case "v1": .v1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dated: "dated"
        case .v1: "v1"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.AzureOpenAIProviderCreateInput {
    public enum ApiMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dated
        case v1
        case other(String)
    }
}
