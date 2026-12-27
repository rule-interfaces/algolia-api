import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterEffects: Hashable, Sendable, JSON.Coded {
        public var outliers: Algolia.Analytics.FilterEffects.Outliers?
        @Named("emptySearch")
        public var emptySearch: Algolia.Analytics.FilterEffects.EmptySearch?

        public init(outliers: Algolia.Analytics.FilterEffects.Outliers? = nil, emptySearch: Algolia.Analytics.FilterEffects.EmptySearch? = nil) {
            self.outliers = outliers
            self.emptySearch = emptySearch
        }
    }
}

extension Algolia.Analytics.FilterEffects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outliers: Hashable, Sendable, JSON.Coded {
        @Named("usersCount")
        public var usersCount: Int64?
        @Named("trackedSearchesCount")
        public var trackedSearchesCount: Int64?

        public init(usersCount: Int64? = nil, trackedSearchesCount: Int64? = nil) {
            self.usersCount = usersCount
            self.trackedSearchesCount = trackedSearchesCount
        }
    }
}

extension Algolia.Analytics.FilterEffects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmptySearch: Hashable, Sendable, JSON.Coded {
        @Named("usersCount")
        public var usersCount: Int64?
        @Named("trackedSearchesCount")
        public var trackedSearchesCount: Int64?

        public init(usersCount: Int64? = nil, trackedSearchesCount: Int64? = nil) {
            self.usersCount = usersCount
            self.trackedSearchesCount = trackedSearchesCount
        }
    }
}
