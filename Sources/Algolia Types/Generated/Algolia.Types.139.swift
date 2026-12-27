import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionInjectedItem: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var source: Algolia.InjectedItemSource
        public var position: Int64
        public var length: Int64
        public var metadata: Algolia.InjectionInjectedItem.Metadata?

        public init(key: String, source: Algolia.InjectedItemSource, position: Int64, length: Int64, metadata: Algolia.InjectionInjectedItem.Metadata? = nil) {
            self.key = key
            self.source = source
            self.position = position
            self.length = length
            self.metadata = metadata
        }
    }
}

extension Algolia.InjectionInjectedItem.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hits: Hashable, Sendable, JSON.Coded {
        @Named("addItemKey")
        public var addItemKey: Bool?
        public var extra: JSON?

        public init(addItemKey: Bool? = nil, extra: JSON? = nil) {
            self.addItemKey = addItemKey
            self.extra = extra
        }
    }
}

extension Algolia.InjectionInjectedItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var hits: Algolia.InjectionInjectedItem.Metadata.Hits?

        public init(hits: Algolia.InjectionInjectedItem.Metadata.Hits? = nil) {
            self.hits = hits
        }
    }
}
