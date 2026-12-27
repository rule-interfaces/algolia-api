import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgoliaRecommendToolConfig: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Algolia.Agent.Studio.AlgoliaRecommendToolConfig.TypeValue
        @Named("allowedConfigs")
        public var allowedConfigs: [Algolia.Agent.Studio.AlgoliaRecommendToolIndexConfig]?
        @Named("predefinedRecommendParameters")
        public var predefinedRecommendParameters: JSON?

        public init(name: String, allowedConfigs: [Algolia.Agent.Studio.AlgoliaRecommendToolIndexConfig]? = nil, predefinedRecommendParameters: JSON? = nil) {
            self.name = name
            self.allowedConfigs = allowedConfigs
            self.predefinedRecommendParameters = predefinedRecommendParameters
            self.type = .algoliaRecommend
        }

        private init(
            name: String,
            type: Algolia.Agent.Studio.AlgoliaRecommendToolConfig.TypeValue,
            allowedConfigs: [Algolia.Agent.Studio.AlgoliaRecommendToolIndexConfig]?,
            predefinedRecommendParameters: JSON?
        ) {
            self.name = name
            self.type = type
            self.allowedConfigs = allowedConfigs
            self.predefinedRecommendParameters = predefinedRecommendParameters
        }
    }
}

extension Algolia.Agent.Studio.AlgoliaRecommendToolConfig.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AlgoliaRecommendToolConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case algoliaRecommend = "algolia_recommend"
    }
}
