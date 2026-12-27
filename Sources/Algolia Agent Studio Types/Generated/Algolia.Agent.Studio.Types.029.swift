import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgoliaSearchToolConfig: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Algolia.Agent.Studio.AlgoliaSearchToolConfig.TypeValue
        public var indices: [Algolia.Agent.Studio.AlgoliaSearchToolIndexConfig]
        public var mode: Algolia.Agent.Studio.AlgoliaSearchToolConfig.Mode?
        @Named("allowUnlistedIndices")
        public var allowUnlistedIndices: Bool?

        public init(name: String, indices: [Algolia.Agent.Studio.AlgoliaSearchToolIndexConfig], mode: Algolia.Agent.Studio.AlgoliaSearchToolConfig.Mode? = nil, allowUnlistedIndices: Bool? = nil) {
            self.name = name
            self.indices = indices
            self.mode = mode
            self.allowUnlistedIndices = allowUnlistedIndices
            self.type = .algoliaSearchIndex
        }

        private init(
            name: String,
            type: Algolia.Agent.Studio.AlgoliaSearchToolConfig.TypeValue,
            indices: [Algolia.Agent.Studio.AlgoliaSearchToolIndexConfig],
            mode: Algolia.Agent.Studio.AlgoliaSearchToolConfig.Mode?,
            allowUnlistedIndices: Bool?
        ) {
            self.name = name
            self.type = type
            self.indices = indices
            self.mode = mode
            self.allowUnlistedIndices = allowUnlistedIndices
        }
    }
}

extension Algolia.Agent.Studio.AlgoliaSearchToolConfig.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AlgoliaSearchToolConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static": .`static`
            case "dynamic": .dynamic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "static"
        case .dynamic: "dynamic"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.AlgoliaSearchToolConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case algoliaSearchIndex = "algolia_search_index"
    }
}

extension Algolia.Agent.Studio.AlgoliaSearchToolConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case dynamic
        case other(String)
    }
}
