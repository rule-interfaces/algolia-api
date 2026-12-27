import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalInjectedItem: Hashable, Sendable, JSON.Coded {
        public var items: [Algolia.ExternalInjectedItem.Items]

        public init(items: [Algolia.ExternalInjectedItem.Items]) {
            self.items = items
        }
    }
}

extension Algolia.ExternalInjectedItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var metadata: JSON?

        public init(objectId: String, metadata: JSON? = nil) {
            self.objectId = objectId
            self.metadata = metadata
        }
    }
}
