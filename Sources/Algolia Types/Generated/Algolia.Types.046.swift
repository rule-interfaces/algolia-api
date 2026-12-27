import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionRule: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var consequence: Algolia.CompositionRule.Consequence
        public var conditions: [Algolia.CompositionCondition]?
        public var description: String?
        public var enabled: Bool?
        public var validity: [Algolia.TimeRange]?
        public var tags: [String]?

        public init(
            objectId: String,
            consequence: Algolia.CompositionRule.Consequence,
            conditions: [Algolia.CompositionCondition]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            validity: [Algolia.TimeRange]? = nil,
            tags: [String]? = nil
        ) {
            self.objectId = objectId
            self.consequence = consequence
            self.conditions = conditions
            self.description = description
            self.enabled = enabled
            self.validity = validity
            self.tags = tags
        }
    }
}

extension Algolia.CompositionRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Consequence: Hashable, Sendable, JSON.Coded {
        public var behavior: Algolia.CompositionBehavior

        public init(behavior: Algolia.CompositionBehavior) {
            self.behavior = behavior
        }
    }
}
