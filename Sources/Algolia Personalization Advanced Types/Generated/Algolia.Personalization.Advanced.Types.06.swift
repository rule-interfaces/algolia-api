import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeUser: Hashable, Sendable, JSON.Coded {
        public var version: String
        @Named("userID")
        public var userId: String
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: String
        public var search: [String: Algolia.Personalization.Advanced.SearchFilters]

        public init(version: String, userId: String, lastUpdatedAt: String, search: [String: Algolia.Personalization.Advanced.SearchFilters]) {
            self.version = version
            self.userId = userId
            self.lastUpdatedAt = lastUpdatedAt
            self.search = search
        }
    }
}
