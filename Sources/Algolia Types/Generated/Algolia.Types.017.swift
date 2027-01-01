import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var consequence: Algolia.Consequence
        public var conditions: [Algolia.Condition]?
        public var description: String?
        public var enabled: Bool?
        public var validity: [Algolia.TimeRange]?
        public var tags: [String]?
        public var scope: String?
        public var condition: Algolia.Condition?

        @inline(never)
        public init(
            objectId: String,
            consequence: Algolia.Consequence,
            conditions: [Algolia.Condition]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            validity: [Algolia.TimeRange]? = nil,
            tags: [String]? = nil,
            scope: String? = nil,
            condition: Algolia.Condition? = nil
        ) {
            self.objectId = objectId
            self.consequence = consequence
            self.conditions = conditions
            self.description = description
            self.enabled = enabled
            self.validity = validity
            self.tags = tags
            self.scope = scope
            self.condition = condition
        }
    }
}
