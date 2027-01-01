import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgoliaSearchToolIndexConfig: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var description: String
        @Named("enhancedDescription")
        public var enhancedDescription: String?
        @Named("searchParameters")
        public var searchParameters: Algolia.Agent.Studio.SearchParameters?
        @Named("searchControls")
        public var searchControls: Algolia.Agent.Studio.IndexSearchParameters?

        @inline(never)
        public init(
            index: String,
            description: String,
            enhancedDescription: String? = nil,
            searchParameters: Algolia.Agent.Studio.SearchParameters? = nil,
            searchControls: Algolia.Agent.Studio.IndexSearchParameters? = nil
        ) {
            self.index = index
            self.description = description
            self.enhancedDescription = enhancedDescription
            self.searchParameters = searchParameters
            self.searchControls = searchControls
        }
    }
}
