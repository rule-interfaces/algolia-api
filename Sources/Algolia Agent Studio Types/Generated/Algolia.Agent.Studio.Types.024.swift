import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpactAnalytics: Hashable, Sendable, JSON.Coded {
        @Named("hasView")
        public var hasView: Bool
        @Named("hasClick")
        public var hasClick: Bool
        @Named("hasConversion")
        public var hasConversion: Bool
        @Named("hasAlgoliaSearch")
        public var hasAlgoliaSearch: Bool

        public init(hasView: Bool, hasClick: Bool, hasConversion: Bool, hasAlgoliaSearch: Bool) {
            self.hasView = hasView
            self.hasClick = hasClick
            self.hasConversion = hasConversion
            self.hasAlgoliaSearch = hasAlgoliaSearch
        }
    }
}
