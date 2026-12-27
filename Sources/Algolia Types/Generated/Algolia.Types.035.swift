import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("createdAt")
        public var createdAt: String

        public init(key: String, createdAt: String) {
            self.key = key
            self.createdAt = createdAt
        }
    }
}

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardEntries: Hashable, Sendable, JSON.Coded {
        public var plurals: [String: Bool]?
        public var stopwords: [String: Bool]?
        public var compounds: [String: Bool]?

        public init(plurals: [String: Bool]? = nil, stopwords: [String: Bool]? = nil, compounds: [String: Bool]? = nil) {
            self.plurals = plurals
            self.stopwords = stopwords
            self.compounds = compounds
        }
    }
}
