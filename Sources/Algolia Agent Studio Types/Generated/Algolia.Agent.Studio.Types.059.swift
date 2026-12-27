import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgoliaRecommendToolIndexConfig: Hashable, Sendable, JSON.Coded {
        public var index: String
        @Named("modelName")
        public var modelName: String
        public var description: String?

        public init(index: String, modelName: String, description: String? = nil) {
            self.index = index
            self.modelName = modelName
            self.description = description
        }
    }
}
