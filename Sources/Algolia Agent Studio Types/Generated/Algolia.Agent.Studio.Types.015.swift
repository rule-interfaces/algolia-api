public import JSON

extension Algolia.Agent.Studio {
    public enum InputUnion: Hashable, Sendable, JSON.Coded {
        indirect case azureOpenAiProviderCreateInput(Algolia.Agent.Studio.AzureOpenAIProviderCreateInput)
        indirect case openAiProviderInput(Algolia.Agent.Studio.OpenAIProviderInput)
        indirect case azureOpenAiProviderInput(Algolia.Agent.Studio.AzureOpenAIProviderInput)
        indirect case openAiCompatibleProviderInput(Algolia.Agent.Studio.OpenAICompatibleProviderInput)
        indirect case baseProviderInput(Algolia.Agent.Studio.BaseProviderInput)
        indirect case anthropicProviderInput(Algolia.Agent.Studio.AnthropicProviderInput)
        indirect case xaiProviderInput(Algolia.Agent.Studio.XAIProviderInput)
        indirect case mistralProviderInput(Algolia.Agent.Studio.MistralProviderInput)
        indirect case vertexAiProviderInput(Algolia.Agent.Studio.VertexAIProviderInput)
        indirect case algoliaManagedLlmCreateInput(JSON)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.InputUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Agent.Studio.has(json, ["apiKey", "azureEndpoint", "azureDeployment"]) {
                    do throws(JSON.Error) {
                        return .azureOpenAiProviderCreateInput(try Algolia.Agent.Studio.AzureOpenAIProviderCreateInput.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Agent.Studio.has(json, ["apiKey", "azureEndpoint", "azureDeployment"]) {
                    return .azureOpenAiProviderInput(try Algolia.Agent.Studio.AzureOpenAIProviderInput.coder.parse(json: json))
                }
                if json.isObject && Algolia.Agent.Studio.has(json, ["apiKey", "baseUrl", "defaultModel"]) {
                    return .openAiCompatibleProviderInput(try Algolia.Agent.Studio.OpenAICompatibleProviderInput.coder.parse(json: json))
                }
                if json.isObject && Algolia.Agent.Studio.has(json, ["apiKey"]) {
                    do throws(JSON.Error) {
                        return .openAiProviderInput(try Algolia.Agent.Studio.OpenAIProviderInput.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Agent.Studio.has(json, ["apiKey"]) {
                    do throws(JSON.Error) {
                        return .baseProviderInput(try Algolia.Agent.Studio.BaseProviderInput.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Agent.Studio.has(json, ["apiKey"]) {
                    do throws(JSON.Error) {
                        return .anthropicProviderInput(try Algolia.Agent.Studio.AnthropicProviderInput.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Agent.Studio.has(json, ["apiKey"]) {
                    do throws(JSON.Error) {
                        return .xaiProviderInput(try Algolia.Agent.Studio.XAIProviderInput.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Agent.Studio.has(json, ["apiKey"]) { return .mistralProviderInput(try Algolia.Agent.Studio.MistralProviderInput.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .vertexAiProviderInput(try Algolia.Agent.Studio.VertexAIProviderInput.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .algoliaManagedLlmCreateInput(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .azureOpenAiProviderCreateInput(let value): try Algolia.Agent.Studio.AzureOpenAIProviderCreateInput.coder.json(value)
                case .openAiProviderInput(let value): try Algolia.Agent.Studio.OpenAIProviderInput.coder.json(value)
                case .azureOpenAiProviderInput(let value): try Algolia.Agent.Studio.AzureOpenAIProviderInput.coder.json(value)
                case .openAiCompatibleProviderInput(let value): try Algolia.Agent.Studio.OpenAICompatibleProviderInput.coder.json(value)
                case .baseProviderInput(let value): try Algolia.Agent.Studio.BaseProviderInput.coder.json(value)
                case .anthropicProviderInput(let value): try Algolia.Agent.Studio.AnthropicProviderInput.coder.json(value)
                case .xaiProviderInput(let value): try Algolia.Agent.Studio.XAIProviderInput.coder.json(value)
                case .mistralProviderInput(let value): try Algolia.Agent.Studio.MistralProviderInput.coder.json(value)
                case .vertexAiProviderInput(let value): try Algolia.Agent.Studio.VertexAIProviderInput.coder.json(value)
                case .algoliaManagedLlmCreateInput(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
