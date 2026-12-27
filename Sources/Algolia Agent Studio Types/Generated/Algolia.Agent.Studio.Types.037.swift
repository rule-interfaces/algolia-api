public import JSON

extension Algolia.Agent.Studio {
    public enum ItemsUnion: Hashable, Sendable, JSON.Coded {
        indirect case clientSideToolConfig(Algolia.Agent.Studio.ClientSideToolConfig)
        indirect case algoliaSearchToolConfig(Algolia.Agent.Studio.AlgoliaSearchToolConfig)
        indirect case algoliaRecommendToolConfig(Algolia.Agent.Studio.AlgoliaRecommendToolConfig)
        indirect case algoliaGroupedResultsToolConfig(Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig)
        indirect case algoliaGroupedResultsCompatToolConfig(Algolia.Agent.Studio.AlgoliaGroupedResultsCompatToolConfig)
        indirect case algoliaCompareProductsToolConfig(Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig)
        indirect case mcpServerToolConfig(Algolia.Agent.Studio.McpServerToolConfig)
        indirect case unknownToolConfig(Algolia.Agent.Studio.UnknownToolConfig)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.ItemsUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp_tools") && json["transport"] == .string("streamable_http") {
                    return .mcpServerToolConfig(try Algolia.Agent.Studio.McpServerToolConfig.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("algolia_grouped_results") && json["name"] == .string("algolia_grouped_results") {
                    return .algoliaGroupedResultsToolConfig(try Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("algolia_display_results") && json["name"] == .string("algolia_display_results") {
                    return .algoliaGroupedResultsCompatToolConfig(try Algolia.Agent.Studio.AlgoliaGroupedResultsCompatToolConfig.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("algolia_compare_products") && json["name"] == .string("algolia_compare_products") {
                    return .algoliaCompareProductsToolConfig(try Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("client_side") { return .clientSideToolConfig(try Algolia.Agent.Studio.ClientSideToolConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("algolia_search_index") { return .algoliaSearchToolConfig(try Algolia.Agent.Studio.AlgoliaSearchToolConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("algolia_recommend") { return .algoliaRecommendToolConfig(try Algolia.Agent.Studio.AlgoliaRecommendToolConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .unknownToolConfig(try Algolia.Agent.Studio.UnknownToolConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clientSideToolConfig(let value): try Algolia.Agent.Studio.ClientSideToolConfig.coder.json(value)
                case .algoliaSearchToolConfig(let value): try Algolia.Agent.Studio.AlgoliaSearchToolConfig.coder.json(value)
                case .algoliaRecommendToolConfig(let value): try Algolia.Agent.Studio.AlgoliaRecommendToolConfig.coder.json(value)
                case .algoliaGroupedResultsToolConfig(let value): try Algolia.Agent.Studio.AlgoliaGroupedResultsToolConfig.coder.json(value)
                case .algoliaGroupedResultsCompatToolConfig(let value): try Algolia.Agent.Studio.AlgoliaGroupedResultsCompatToolConfig.coder.json(value)
                case .algoliaCompareProductsToolConfig(let value): try Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.coder.json(value)
                case .mcpServerToolConfig(let value): try Algolia.Agent.Studio.McpServerToolConfig.coder.json(value)
                case .unknownToolConfig(let value): try Algolia.Agent.Studio.UnknownToolConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
