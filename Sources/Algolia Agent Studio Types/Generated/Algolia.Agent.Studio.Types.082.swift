import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexSearchParameters: Hashable, Sendable, JSON.Coded {
        public var query: Algolia.Agent.Studio.TextParam?
        @Named("hitsPerPage")
        public var hitsPerPage: Algolia.Agent.Studio.NumberParam?
        public var page: Algolia.Agent.Studio.NumberParam?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: Algolia.Agent.Studio.StringArrayParam?
        @Named("responseFields")
        public var responseFields: Algolia.Agent.Studio.StringArrayParam?
        public var distinct: Algolia.Agent.Studio.BooleanParam?
        public var facets: Algolia.Agent.Studio.FacetsParam?
        public var custom: JSON?
        public var filters: Algolia.Agent.Studio.FiltersParam?

        public init(
            query: Algolia.Agent.Studio.TextParam? = nil,
            hitsPerPage: Algolia.Agent.Studio.NumberParam? = nil,
            page: Algolia.Agent.Studio.NumberParam? = nil,
            attributesToRetrieve: Algolia.Agent.Studio.StringArrayParam? = nil,
            responseFields: Algolia.Agent.Studio.StringArrayParam? = nil,
            distinct: Algolia.Agent.Studio.BooleanParam? = nil,
            facets: Algolia.Agent.Studio.FacetsParam? = nil,
            custom: JSON? = nil,
            filters: Algolia.Agent.Studio.FiltersParam? = nil
        ) {
            self.query = query
            self.hitsPerPage = hitsPerPage
            self.page = page
            self.attributesToRetrieve = attributesToRetrieve
            self.responseFields = responseFields
            self.distinct = distinct
            self.facets = facets
            self.custom = custom
            self.filters = filters
        }
    }
}
