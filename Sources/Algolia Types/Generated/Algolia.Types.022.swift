import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendRule: Hashable, Sendable, JSON.Coded {
        @Named("_metadata")
        public var metadata: Algolia.RecommendRule.Metadata?
        @Named("objectID")
        public var objectId: String?
        public var condition: Algolia.RecommendCondition?
        public var consequence: Algolia.RecommendConsequence?
        public var description: String?
        public var enabled: Bool?
        public var validity: [Algolia.TimeRange]?

        public init(
            metadata: Algolia.RecommendRule.Metadata? = nil,
            objectId: String? = nil,
            condition: Algolia.RecommendCondition? = nil,
            consequence: Algolia.RecommendConsequence? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            validity: [Algolia.TimeRange]? = nil
        ) {
            self.metadata = metadata
            self.objectId = objectId
            self.condition = condition
            self.consequence = consequence
            self.description = description
            self.enabled = enabled
            self.validity = validity
        }
    }
}

extension Algolia.RecommendRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("lastUpdate")
        public var lastUpdate: String?

        public init(lastUpdate: String? = nil) {
            self.lastUpdate = lastUpdate
        }
    }
}
