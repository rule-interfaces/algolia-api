import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Composition: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var name: String
        public var behavior: Algolia.CompositionBehavior
        public var description: String?
        @Named("sortingStrategy")
        public var sortingStrategy: [String: String]?
        @Named("_metadata")
        public var metadata: Algolia.CompositionMetadata?

        public init(
            objectId: String,
            name: String,
            behavior: Algolia.CompositionBehavior,
            description: String? = nil,
            sortingStrategy: [String: String]? = nil,
            metadata: Algolia.CompositionMetadata? = nil
        ) {
            self.objectId = objectId
            self.name = name
            self.behavior = behavior
            self.description = description
            self.sortingStrategy = sortingStrategy
            self.metadata = metadata
        }
    }
}
